from pathlib import Path
import math, random, struct, wave
root=Path('enhanced-edition')
rng=random.Random(10)
p=root/'assets/audio/atmosphere/camera_shutter.wav'
with wave.open(str(p),'wb') as w:
 w.setparams((1,2,22050,0,'NONE','not compressed'))
 samples=[]
 for i in range(11025):
  t=i/22050
  envelope=sum(math.exp(-(t-start)*95) if t>=start else 0 for start in (.02,.13))
  x=.32*envelope*(.65*rng.uniform(-1,1)+.35*math.sin(2*math.pi*1800*t))
  samples.append(struct.pack('<h',int(max(-1,min(1,x))*32767)))
 w.writeframes(b''.join(samples))
p=root/'scripts/atmosphere/scare_catalog.gd'
s=p.read_text(); pos=s.rfind('\n\t]'); s=s[:pos].rstrip()+',\n'+'''        {"id":"six_promise", "source":"six_note", "zone":Vector3(-4.5,0,-19.5), "radius":2.2, "point":Vector3(-7,1.2,-23), "effect":"sound", "sound":"shutter", "priority":7},
        {"id":"six_missing", "source":"six_trace", "zone":Vector3(0,0,-14), "radius":2.2, "point":Vector3(1.48,1.2,-12), "effect":"panel", "sound":"knock", "priority":7},
        {"id":"six_intercom", "source":"six_replay", "zone":Vector3(0,0,-12), "radius":2.2, "point":Vector3(1,1.6,-16), "effect":"silence", "sound":"interruption", "priority":7},
        {"id":"six_negative", "source":"six_negatives", "zone":Vector3(0,0,-22), "radius":2.2, "point":Vector3(1.1,.025,-19.5), "effect":"shadow", "sound":"shutter", "priority":8}
'''+s[pos:]; p.write_text(s)
p=root/'scripts/atmosphere/scare_effects.gd'; s=p.read_text().replace('const SOUNDS = {','const SOUNDS = {\n\t"shutter": preload("res://assets/audio/atmosphere/camera_shutter.wav"),'); s=s.replace('["staff_return","intercom_break"]','["staff_return","intercom_break","six_negative","six_intercom"]'); s=s.replace('effect = event.effect','if event.get("id", "").begins_with("six_"):\n\t\treveal_point = event.point\n\teffect = event.effect'); p.write_text(s)
p=root/'scripts/atmosphere/ambience.gd'; s=p.read_text().replace('const DETAILS = [','const DETAILS = [preload("res://assets/audio/atmosphere/soft_step.wav"), preload("res://assets/audio/atmosphere/interruption.wav"), '); p.write_text(s)
p=root/'export_presets.cfg'; s=p.read_text().replace('export_files=PackedStringArray(', 'export_files=PackedStringArray("res://assets/audio/atmosphere/camera_shutter.wav", '); p.write_text(s)
