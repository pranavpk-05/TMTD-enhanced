from pathlib import Path
root=Path('enhanced-edition')
for name in ['mathew','mishallll','pranav','sheethal','zia']:
 p=root/f'assets/story/portraits/{name}.jpg.import'
 s=p.read_text().replace('process/size_limit=0','process/size_limit=1024').replace('mipmaps/generate=false','mipmaps/generate=true'); p.write_text(s)
p=root/'scripts/story/physical_photos.gd'; s=p.read_text(); s=s.replace('mount.add_child(paper)', '''mount.add_child(paper)
		# Paper-only wear leaves the supplied face texture intact.
		var crease := MeshInstance3D.new()
		var line := BoxMesh.new()
		line.size = Vector3(.002,.37,.001)
		crease.mesh = line
		crease.position = Vector3(-.11,0,-.008)
		crease.rotation.z = .07
		crease.material_override = stock
		paper.add_child(crease)
		if entry[0].ends_with("archive"):
			stock.albedo_color = Color(.12,.08,.045)
			for side in [-1,1]:
				for row in 7:
					var hole := MeshInstance3D.new()
					var cut := BoxMesh.new()
					cut.size = Vector3(.012,.018,.002)
					hole.mesh = cut
					hole.position = Vector3(side*.135,-.14+row*.045,-.009)
					paper.add_child(hole)
		if entry[0].ends_with("trace"):
			backing.size.x = .46
			for index in 3:
				var contact := MeshInstance3D.new()
				var frame := QuadMesh.new()
				frame.size = Vector2(.09,.12)
				contact.mesh = frame
				contact.position = Vector3(-.15+index*.15,-.09,-.012)
				var emulsion := StandardMaterial3D.new()
				emulsion.albedo_texture = STORY.PORTRAITS[["mathew","pranav","zia"][index]]
				emulsion.cull_mode = BaseMaterial3D.CULL_DISABLED
				contact.material_override = emulsion
				paper.add_child(contact)'''); p.write_text(s)
