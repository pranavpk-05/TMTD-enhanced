# Original Phase 7 material library

Ten original 256 x 256 PNGs were generated offline with
scripts/visuals/generate_surfaces.py, using Python's standard library only.
No downloaded samples, external paid assets, fonts or runtime dependencies.

Five surface pairs: plaster, terrazzo, timber, oxidized metal and cloth.
Each main RGBA map contains surface colour in RGB and roughness in alpha;
the paired `_normal.png` contains a tangent-space normal map. Shader materials
do not enable transparency when reading the roughness alpha. Import sidecars
enable mipmaps; source textures use lossless import for portable small maps.
Source PNG total: 392,874 bytes. QA screenshots are not game textures or exports.

The shader uses dominant-axis world projection for stationary surfaces and local
projection for the articulated coat and moving legacy door/shelf meshes. Paint
height, damp edge, surface tint and tile seams are uniforms. Shared caches avoid
per-object material generation except when a moving object needs an isolated
projection setting. Maps and shader are explicitly included in both presets.

These are authored procedural materials, not scanned PBR assets. Read PHASE7_REPORT.md
for visual review, known simplified props and target-verification limits.
