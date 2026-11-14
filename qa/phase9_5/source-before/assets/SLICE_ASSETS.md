# Phase 3 asset provenance and replacement

All slice assets are newly authored here. No original game assets were imported.

- `ui/tara_drawing.svg`: original vector drawing matching the story's seven
  windows, four circled people, yellow handrail, walker uprights and red pot.
  The identical texture appears on the physical sheet and inspection front.
  The reverse is represented by its accessible pencil transcription. It is a
  first visual treatment, not final commissioned child artwork.
- `audio/slice/*.wav`: deterministic locally synthesized mono sound placeholders
  (22,050 Hz, 16-bit PCM): bell/motor, crank, door and four-second room tone.
  They have no sampled third-party content or recorded dialogue. Replace files
  at these paths or update the scene's AudioStream resources. No lip sync or
  finished voice acting is claimed.
- Reception/corridor architecture, counter, fixtures, benches, door, signs and
  torch proxy are authored primitives and simple Godot materials in
  `scenes/slice/Reception.tscn`. Each is a named replaceable node. Keep collision
  and interaction bodies/contracts when replacing their visual children.
- The torch's current physical proxy is deliberately simple; there is no hand
  animation, production prop library, or recovered original mesh. The beam,
  charge, on/off and crank interaction are implemented gameplay.

This phase prioritizes a complete small playable route with coherent lighting,
material colors, signage and readable evidence. Texture/detail and sound-design
polish remain future production tasks. Keep story-critical marks unchanged when
replacing the illustration; never generate different clue content per stage.
