> M2.9.1 polish: same Sessions 01?04 route, story flags and schema-1 saves. Added RETURN AUDIT sign, articulated motion/turn refinements and expanded Foley reliability checks. See newest NIGHTFALL_HANDOFF.md for evidence and remaining review; no save migration or reset is needed.

# Current development / M2.9 - 2026-11-16

Session 04 is connected to the existing F5 scene `scenes/slice/NightfallOpening.tscn`. Close Session 03's card, use RETURN AUDIT at the suite's west side, enter the new west-service memory-audit room. Compare A/B, read service order/ledger, isolate ROOM and press LEFT, conclude B reconstructs consent, preserve or erase its accessible copy, then play RETURNED CALL and observe the booth. Session 04's ending points to original WITNESS 04 intake, explicitly not yet connected. Existing area/Session 03 replay instructions below remain valid.

Same schema-1 Nightfall save; `finished/session_revealed` still mean Session 03. New `s04_started`, records/clues/test/solved/double/choice/erased/done booleans preserve chapter discoveries and decision. Missing flags default false for M2.8 saves. ROOM selection, player transform, pose and dialogue cursor are transient; replay unfinished playback after reload. A completed Session 04 checkpoint restores an explorable room and ending case note. Erasing B never removes essential progress. New visit resets the whole profile, as before.

See newest NIGHTFALL_HANDOFF.md for actual validation/capture paths and remaining acceptance. Prior recovery snapshot follows; do not restore it over current source to resume M2.9.

---

> Development resumed 2026-11-16: live Double integration now implemented; M2.8 acceptance remains open. See the newest NIGHTFALL_HANDOFF.md section. The recovery snapshot below describes the pre-resume checkpoint.

# Exact game state checkpoint — 2026-11-16

Checkpoint scope: preserve the complete on-disk Enhanced Edition at **M2.8 — The Double Character Overhaul and Horror Audio Repair**. No gameplay implementation was changed for this checkpoint. Read `NIGHTFALL_HANDOFF.md` and `AGENTS.md` before continuing. Historical notes below the new handoff section describe earlier builds and are not current acceptance claims.

## Playable game and endpoint

- Working project: `C:\Users\prana\TMTD-Enhanced-Work\enhanced-edition`.
- F5 main scene: `res://scenes/slice/NightfallOpening.tscn`, inheriting `Reception.tscn`. Connected facility geometry is added at runtime by `nightfall_facility.gd` and `nightfall_reconstruction.gd`; it is not all visible as a hand-authored scene tree in the editor.
- Current route: storm forecourt/security entrance → reception → corridor → apartment 101 → CONTROL/102 → lower archive → CONTROL source comparison/broadcast/isolation → west service through 101 → sealed recording suite.
- Current story endpoint: PLAY ORIGINAL reveals Session 03 from seven years ago, with the protagonist as subject and the incoming caller identified as synthetic. The Double rises/turns behind the glass. The sister's authentic refusal remains unresolved. The final modal and objective say Session 03 recovered; no later chapter is connected to this route.
- Last objective before completion: return to 101, enter west service and inspect the sealed recording suite. Completion requires isolation, final dialogue completion, at least 10 seconds of finale time and at least 1.5 seconds viewing the figure within 8 metres. Completion stores `nightfall.session_revealed=true` and `nightfall.finished=true`.
- This playable slice endpoint is separate from the development stopping point, M2.8. It is not a complete ten-minute campaign or evidence of final horror/art acceptance. `project.godot` retains historical config/version `0.9.5-phase9_5`; the runtime SLICE_READY message is also inherited and does not identify this milestone.

## Implemented interactions and encounters

WASD movement, Shift run, mouse look, E interaction, F flashlight, Tab evidence, Esc pause/settings; Space jump is currently enabled by Nightfall. Reception acquisition/log checks unlock the corridor. Entry, apartment and control doors are interactive and persist. Apartment link enables archive feed/shutter; tape recovery enables source comparison. Audition RELAY, then choose LOCAL to retain her authentic refusal. LOCAL alone does not solve the puzzle. Wait for broadcast/dialogue release before ISOLATE. Isolation opens the west service barrier and original-session interaction. Observation glazing remains a sealed visual staging space.

Authored encounters include delayed following footsteps, stopped-player tail (currently two queued steps, superseding the older three-step handoff), reception/apartment knocks, archive flashlight-led Double reveal/glance shift and nonlethal retreat consequence, control broadcast/response with light/CCTV interference, and recording-suite reveal. Two shared low-resolution live CCTV feeds service four control monitors. These are scripted encounters, not a complete pursuit/survival system.

## Replay to the endpoint

1. Import `project.godot` in **Godot 4.7.2**, keep Compatibility, wait for imports, press F5. F6 runs the selected scene and may bypass the intended route.
2. Existing profile resumes its discoveries. For a fresh visit use the pause menu's new-visit action only after making a separate save copy: that action resets the profile's checkpoint and backups.
3. Enter reception; take torch, inspect tray transcript, then transmission log. Close evidence modals and open corridor door.
4. Follow corridor to the junction; open 101 on the left and take ARCHIVE LINK. Cross to CONTROL/102 and use ARCHIVE FEED.
5. Descend the central maintenance ramp; recover LOCAL 03. Back away from the Double and return up the ramp.
6. In CONTROL audition RELAY, then select LOCAL. Close evidence panels and allow broadcast/audio to finish; use ISOLATE.
7. Return to 101, follow released west service to the recording suite. Use PLAY ORIGINAL, look at the figure through the glass and wait for the final card.

## Actual saved state and restoration

`user://` resolves on this Windows account to `%APPDATA%\TMTD-Enhanced-Edition` (`C:\Users\prana\AppData\Roaming\TMTD-Enhanced-Edition`), due to the custom user directory in `project.godot`.

Progress is in `nightfall-opening-checkpoint.json`, with `.bak` previous state and `.tmp` during writes; schema version 1. Legacy Enhanced progression uses separate `slice-checkpoint.json` and `.bak`. Audio preferences, when created, use `nightfall-audio.cfg` and legacy `atmosphere-settings.cfg`. No settings files were present at the initial root-level profile inventory. Never restore a QA settings file over the user's preferences implicitly.

The original user save at capture has torch/transcript/log, corridor door, arrived/entered, apartment/control doors and tape flags; it has no decoded/isolated/finished/session_revealed flags. This is a real partial save, not the current story endpoint. All four existing JSON/BAK files were copied byte-for-byte into the backup's `gameplay-saves/existing-user-profile/` with SHA-256 provenance. The legacy save is retained without interpretation as Nightfall progression.

A **verified completed-story checkpoint** was subsequently generated through the supported gameplay/save mechanism by `tests/nightfall_input_walk.gd` on a disposable restored copy: physical movement and E-key route, 0 failures, 82.393 seconds of automated route time, followed by scene reload. The save has `finished`, `session_revealed`, `isolated`, `decoded`, both source auditions, power/link/tape and door flags. It is preserved separately at `gameplay-saves/verified-input-route-endpoint/nightfall-opening-checkpoint.json` with matching `.bak` and provenance. This checkpoint was not fabricated or installed over the original user save. Automated steering and modal closure are not a human playthrough. Godot's actual isolated user directory was queried before copying, since an absolute custom-dir setting was sanitized under APPDATA; that exact resolved location is recorded in the archive's provenance/results.

The storage persists discoveries, room/barrier state, scare history, charge and boolean story flags. It does **not** serialize exact player position/yaw, animation pose, dialogue cursor/queue, encounter timers, active audio playback or an in-progress cinematic. Scene reload reconstructs the world from flags; the endpoint save is a completed-story state, not a mid-cinematic suspension. In-progress finale playback must be replayed using PLAY ORIGINAL. Exact suspension would require a future versioned transient-state/transform serialization design and tests; none was added here.

To restore a backed-up profile, close Godot first, copy the current user profile to a separate safety folder, then copy the chosen checkpoint JSON (and its matching backup if desired) into the custom user directory. Do not mix files from the original partial profile and the separately labeled verified endpoint profile. Preserve current saves before any replacement.

## Verification and backup

Final verification results, labeled endpoint-save provenance, archive location and Git outcome are recorded in the top section of `NIGHTFALL_HANDOFF.md`. The ZIP contains `project/`, `gameplay-saves/` and `checkpoint-audit/`; audit manifests record every project file's SHA-256 and the original save hashes. Restore the entire `project/` directory, including `.uid` and source `.import` sidecars; regenerate `.godot/` with the matching engine. Never copy an earlier recovery archive over this checkpoint.

The archive excludes generated caches, build/export outputs, temporary QA captures/audio/movies/logs, redundant recovery ZIPs/source-before snapshots, local tool/private directories and secrets. Required assets, source import settings, source scenes/scripts, shaders, resources, tests, tools and documentation are retained. Git history is preserved separately as a bundle when available. Unsaved editor buffers cannot be recovered from source inspection; no claim is made about an external editor's unsaved memory.
