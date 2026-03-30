import bpy
import os

  
def rename(path, name):
	dir = os.path.dirname(path)
	_, ext = os.path.splitext(path)
	return os.path.join(dir, name + ext)

def scene(name):
	scene = bpy.data.scenes.get(name)
	if not scene:
		print("Scene not found")
	return scene

def sequences(scene, prefix=""):
	return [seq for seq in scene.sequence_editor.sequences_all if seq.name.startswith(prefix)]

def objects(scene, type="FONT", prefix=""):
	objects = []
	print(type)
	for obj in scene.objects:
		if obj.type == "FONT" and obj.name.startswith(prefix):
			objects.append(obj)   
	return objects

def redo(scene, replacements):
	
	for prefix, name in replacements.items():
		
		for text in objects(scene, 'FONT'):
			retext(text, name)
			
		for sequence in sequences(scene, prefix):
			restrip(sequence, name)
			bpy.ops.sequencer.reload()
	
def retext(text, new):
	old = text.data.body 
	text.data.body = new
	print(text.name + ": " + old + " -> " + new)
	 
def restrip(sequence, new):
	  
	if sequence.type == 'TEXT':
		sequence.text = new
			
	elif sequence.type in ['IMAGE', 'MOVIE']:
		path = rename(sequence.filepath, new)
		print(sequence.name + ": " + sequence.filepath + " -> " + path)
		sequence.filepath = path

		  

def output(scene, name):
	if scene:
		path = rename(scene.render.filepath, name)
		scene.render.filepath = path

		bpy.ops.render.render(animation=True, use_viewport=False, scene=scene.name)
