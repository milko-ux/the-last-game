# ============================================================
# THE APP ICON (STEP_6_BRIEF_ICON.md, 2026-12-14). Renders the creature
# from our own model (assets/models/creature.glb) in Blender, headless --
# no AI image anywhere. The clay is the game's (creature.gd's fragment():
# the lilac CLAY_BOOST on the clay, not the eye; roughness 0.8; a fine
# grain), the light is the canyon's (a warm low sun, lilac shadows, never
# black). One shot per direction:
#
#   Blender -b --python tools/blender/icon.py -- <shot> <out.png> [size] [samples]
#
#   shot: eye     the face, close, the one eye big
#         peek    the creature rising into frame from the bottom edge
#         full    the whole creature, centred, on the sky
# Rendered on a clear background (RGBA): the sky goes under it afterwards
# in exact colours (a sky drawn inside the render comes out grey through
# the view transform). The icon itself has no transparency -- iOS refuses
# one with an alpha channel.
# ============================================================
import bpy, math, sys
from mathutils import Vector

ARGS = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else []
SHOT = ARGS[0] if ARGS else "eye"
OUT = ARGS[1] if len(ARGS) > 1 else "/tmp/icon.png"
SIZE = int(ARGS[2]) if len(ARGS) > 2 else 1024
SAMPLES = int(ARGS[3]) if len(ARGS) > 3 else 96
MODEL = __file__.rsplit("/tools/", 1)[0] + "/assets/models/creature.glb"
CLAY_BOOST = (1.1, 1.06, 1.32)

# The sky behind: the canyon's hazy lilac-to-cream (top -> bottom).
SKY_TOP = (0.62, 0.58, 0.80)
SKY_BOTTOM = (0.97, 0.90, 0.84)


def lin(c):
    return tuple(x ** 2.2 for x in c)


bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.gltf(filepath=MODEL)
body = [o for o in bpy.data.objects if o.type == "MESH"][0]
for p in body.data.polygons:
    p.use_smooth = True

# --- the clay: the game's shader, in nodes
mat = body.data.materials[0]
nt = mat.node_tree
tex = [n for n in nt.nodes if n.type == "TEX_IMAGE"][0]
bsdf = [n for n in nt.nodes if n.type == "BSDF_PRINCIPLED"][0]
sep = nt.nodes.new("ShaderNodeSeparateColor")
nt.links.new(tex.outputs["Color"], sep.inputs["Color"])
bg = nt.nodes.new("ShaderNodeMath"); bg.operation = "SUBTRACT"
nt.links.new(sep.outputs[2], bg.inputs[0]); nt.links.new(sep.outputs[1], bg.inputs[1])
m1 = nt.nodes.new("ShaderNodeMapRange"); m1.interpolation_type = "SMOOTHSTEP"
m1.inputs["From Min"].default_value = 0.0; m1.inputs["From Max"].default_value = 0.05
nt.links.new(bg.outputs[0], m1.inputs["Value"])
mx = nt.nodes.new("ShaderNodeMath"); mx.operation = "MAXIMUM"
mx2 = nt.nodes.new("ShaderNodeMath"); mx2.operation = "MAXIMUM"
nt.links.new(sep.outputs[0], mx.inputs[0]); nt.links.new(sep.outputs[1], mx.inputs[1])
nt.links.new(mx.outputs[0], mx2.inputs[0]); nt.links.new(sep.outputs[2], mx2.inputs[1])
m2 = nt.nodes.new("ShaderNodeMapRange"); m2.interpolation_type = "SMOOTHSTEP"
m2.inputs["From Min"].default_value = 0.1; m2.inputs["From Max"].default_value = 0.22
nt.links.new(mx2.outputs[0], m2.inputs["Value"])
mask = nt.nodes.new("ShaderNodeMath"); mask.operation = "MULTIPLY"
nt.links.new(m1.outputs[0], mask.inputs[0]); nt.links.new(m2.outputs[0], mask.inputs[1])
boost = nt.nodes.new("ShaderNodeMix"); boost.data_type = "RGBA"; boost.blend_type = "MULTIPLY"
boost.inputs["Factor"].default_value = 1.0
nt.links.new(tex.outputs["Color"], boost.inputs[6])
boost.inputs[7].default_value = (*CLAY_BOOST, 1.0)
mixc = nt.nodes.new("ShaderNodeMix"); mixc.data_type = "RGBA"
nt.links.new(mask.outputs[0], mixc.inputs["Factor"])
nt.links.new(tex.outputs["Color"], mixc.inputs[6]); nt.links.new(boost.outputs[2], mixc.inputs[7])
nt.links.new(mixc.outputs[2], bsdf.inputs["Base Color"])
bsdf.inputs["Roughness"].default_value = 0.8
# the clay grain: a fine bump, on the clay only
noise = nt.nodes.new("ShaderNodeTexNoise"); noise.inputs["Scale"].default_value = 60.0
bump = nt.nodes.new("ShaderNodeBump"); bump.inputs["Strength"].default_value = 0.12
gm = nt.nodes.new("ShaderNodeMath"); gm.operation = "MULTIPLY"
nt.links.new(noise.outputs["Fac"], gm.inputs[0]); nt.links.new(mask.outputs[0], gm.inputs[1])
nt.links.new(gm.outputs[0], bump.inputs["Height"])
nt.links.new(bump.outputs["Normal"], bsdf.inputs["Normal"])
# a little subsurface: clay, not plastic
if "Subsurface Weight" in bsdf.inputs:
    bsdf.inputs["Subsurface Weight"].default_value = 0.08
    bsdf.inputs["Subsurface Radius"].default_value = (0.3, 0.15, 0.35)

# --- the shots. Blender axes: the eye looks down -y, up is +z.
SHOTS = {
    #        camera position               look at                 lens
    "eye":  (Vector((0.55, -4.6, 0.55)),   Vector((0.05, -0.5, 0.18)), 82.0),
    "peek": (Vector((0.35, -5.2, 0.2)),    Vector((0.0, -0.5, 0.25)),  70.0),
    "full": (Vector((0.9, -6.4, 1.5)),     Vector((0.0, 0.0, -0.12)),  58.0),
}
cpos, look, lens = SHOTS[SHOT]
cam_data = bpy.data.cameras.new("cam"); cam_data.lens = lens
cam = bpy.data.objects.new("cam", cam_data); bpy.context.scene.collection.objects.link(cam)
cam.location = cpos
cam.rotation_euler = (look - cpos).to_track_quat("-Z", "Y").to_euler()
if SHOT == "peek":
    cam.data.shift_y = 0.24     # the creature sits low in frame, rising from the bottom edge
bpy.context.scene.camera = cam

# --- the ground's shadow (full): a shadow catcher under the feet
if SHOT == "full":
    bpy.ops.mesh.primitive_plane_add(size=8.0, location=(0, 0, body.location.z - body.dimensions.z * 0.5 + 0.02))
    bpy.context.active_object.is_shadow_catcher = True

# --- the light: a warm low sun from front-left, a lilac fill (the
# shadows are lilac, never black), a cool rim from behind-right
world = bpy.data.worlds.new("w"); bpy.context.scene.world = world
world.use_nodes = True
world.node_tree.nodes["Background"].inputs["Color"].default_value = (*lin((0.70, 0.64, 0.86)), 1)
world.node_tree.nodes["Background"].inputs["Strength"].default_value = 0.55

def light(kind, name, energy, color, rot, size=None):
    d = bpy.data.lights.new(name, kind); d.energy = energy; d.color = color
    if size is not None and kind == "SUN":
        d.angle = size
    o = bpy.data.objects.new(name, d); o.rotation_euler = rot
    bpy.context.scene.collection.objects.link(o)

light("SUN", "sun", 5.2, (1.0, 0.82, 0.62), (math.radians(58), 0, math.radians(-42)), math.radians(6))
light("SUN", "rim", 3.0, (0.86, 0.84, 1.0), (math.radians(-62), 0, math.radians(145)), math.radians(4))

sc = bpy.context.scene
sc.render.engine = "CYCLES"
sc.cycles.device = "CPU"
sc.cycles.samples = SAMPLES
sc.cycles.use_denoising = True
sc.render.resolution_x = SIZE
sc.render.resolution_y = SIZE
sc.render.film_transparent = True
sc.view_settings.view_transform = "AgX"
sc.view_settings.look = "AgX - Medium High Contrast"
sc.render.image_settings.file_format = "PNG"
sc.render.image_settings.color_mode = "RGBA"
sc.render.filepath = OUT
bpy.ops.render.render(write_still=True)
print("ICON wrote", OUT)
