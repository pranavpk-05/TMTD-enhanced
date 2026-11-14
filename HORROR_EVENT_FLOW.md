# The Building Remembers - implemented event flow

RememberingCourt.tscn inherits MarigoldCourt, which inherits Reception. The memory
controller owns narrative discoveries; the existing court controller still owns
components/power. Existing HUD, player, ray, objective, audio and save owners are
reused. Memory layout and hazards are separate scripts, with no autoload.

1. Original reception drawing and warning remain playable.
2. Staff photograph is inspectable immediately; old knowledge is not falsely hidden.
3. Walker + annex photograph + acquired sheet -> stage_b; recorder channel diagram
   is understood; Anika clips her retrieval tag beside the rear opening.
4. SERVICE restoration -> one service_event notice. It is not replayed on loading
   an already-powered save. The old history display and current indicator differ.
5. Trace + local recording + staff context + stage_b -> stage_c. The same drawing
   gains an interpretation, not marks. Repeated evidence never duplicates items.
6. Original west approach remains reachable with power, regardless of optional
   trap exposure. Final escape and ending commitment are not implemented here.

Psychological misdirection is bounded: reassuring old intercom material versus
current lockout, contradictory paperwork versus physical occupancy, and a familiar
bell recontextualized by the resident call. The later full record explains the
short clip, rather than inventing retroactive rules. Safe annex remains safe.

Persisted booleans include walker, annex, receipts, staff, log, trace, record,
stage_b, stage_c, service_event, hazard exposure and mitigation. Checkpoint validates
types and stage dependencies, accepts older saves without memory, and preserves
unsupported/corrupt files. Restore applies physical tag/shelf state without a
new one-shot scare. There is no time reset, random room shuffle or guilt-reading
threat. Failure to understand a clue never consumes its sole item.

Runtime verification: tests/memory_runtime.gd uses real input, ray targets and
collision movement through the full route. Logs/captures are in qa/phase5.
Run with APPDATA under enhanced-edition/qa/phase5/audit/phase-3/test-profile
and LOCALAPPDATA under enhanced-edition/qa/phase5/local; the fixture guard
refuses to touch normal saves. Add --headless for the non-rendering test and
--fixed-fps 60 for deterministic simulation. Native captures use TMTD_QA_CAPTURE.
