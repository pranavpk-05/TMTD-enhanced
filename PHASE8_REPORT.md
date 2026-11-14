# Phase 8 ? The Final Night

Build 0.8.0-phase8, Godot 4.7.2 Compatibility. **PARTIAL acceptance**: integrated
ending implemented and automated routes pass; human presentation/listening and
HTTPS browser acceptance remain outstanding. No Phase 9.

## Playable continuation

The existing ThreatCourt is extended with a scene-local Finale component.
SERVICE restoration adds the final objective. Return through 101 to the isolated
annex and inspect Compare drawing; gather missing stage C evidence if prompted.
Select low window ? walker ? rear bell. Wrong order gives a clue without damage,
consuming items or preventing retry. The original drawing/front/reverse remain
unchanged; this puzzle interprets its physical route, not a secret code.

Return through the live corridor to the lower SERVICE recess. The existing Round
continues its actual seven-state hearing/sight/search/pursuit behaviour and A?E
encounters. Sprinting/winding still attract it. Reception, annex and lower SERVICE
remain safe. The climax is that return through a known threatened route before
shutdown; no new AI state, teleport, combat ability or forced capture is added.
No timed interaction requires reading under attack.

Four labelled controls along the SERVICE recess's side provide:
- Copy the full recording and draft Anika Sen's accountable correction.
- Seal the named correction (requires copy).
- Leave without correction, confirmed by two separate interactions. This remains
  reversible by sealing until isolation; it is never inferred from a missed clue.
- Master isolation, available only after the drawing route and explicit choice.

Isolation ends the imprint and machinery sound, cancels scares and removes SERVICE
practical light/emission. Navigation fill and original unlocked barriers remain
usable. The saved court.power flag represents the earned SERVICE milestone;
finale.isolated represents current disconnection and overrides presentation.
The Round's state machine is unchanged; its processing and sounds stop on actual
master shutdown. Original safe boundaries are unchanged.

Return through 101 to the west gate. Use the retained key/manual release, then walk
into the marked gate threshold to finish. Escape is a playable retrace, followed by
an original drawing presentation, resolution text, credits, menu and new-visit
button. This scope uses the existing west threshold; no separate exterior level,
animated Yusuf/responders, or voice acting is claimed.

## Narrative resolution

Follows STORY_BIBLE R1?R3, W01?W09 and E1/E2. The low window is the occupied 101A
home recorded as storage. The walker belongs to Mina. Tara was requesting adult
help at the bell; her drawing stayed in Anika's tray before the claimed re-entry.
The live call, RETURN trace, edited extract and backdated maintenance card explain
the mechanical closure and cover story. Anika corrected her clearance but later
signed a re-entry she had not seen. Tara and Mina died before responders arrived.
The Round is an evacuation imprint, neither a resident's ghost nor a moral judge.

E1 carries full recording and named correction to Yusuf, who asks Anika to keep
her name in it. E2 carries the paper while leaving the source for later supervised
retrieval; Yusuf can still give his account. Neither ending grants forgiveness,
resurrects the dead or makes survival depend on confession. The final label reads
?Tara Shaikh, resident of 101A.? Outside time continues.

## Engineering and persistence

Finale owns only final flags, controls and resolution UI. Existing flow dispatches
its interactions before established court/memory handling. Checkpoint validation
accepts boolean finale flags and rejects isolation without a choice. Legacy saves
have no extension and remain supported. Earned final state, choice, shutdown and
ending survive reload; replay resets the checkpoint through the existing restart.
Music is a new original 12-second, 529,244-byte mono PCM chord on the existing
Music bus at -15 dB. Exact synthesis/provenance is in assets/audio/finale/README.md.
Both export presets explicitly include the component and WAV. Renderer and Web
single-thread settings remain unchanged. No paid assets/native dependency added.

## Verification

Tests use isolated APPDATA under qa/phase8/audit/phase-3; real player saves are
untouched. Existing test scripts were not edited. New finale_progression extends
the established input/ray/collision test route through both choices and ending.
It includes the old beginning, all five encounters, generator, evidence and retry,
then wrong-order puzzle, actual recorder controls, refusal of implicit choice,
isolation/reload, west threshold, credits/menu and clean replay.

Headless: final named route **136 checks / 0 failures**; private route **132 / 0**.
Original Phase 3 45, Phase 4 69, Phase 5 128, Phase 6 AI 77, Phase 6 progression 88,
Phase 6.5 atmosphere 55, Phase 7 visuals 94 and Phase 7.5 polish 22: all zero failures.
Native results and final diagnostics are in qa/phase8 logs; screenshots are in
qa/phase8/captures. See the exact results recorded below rather than inferring a
human playtest from native automation. Initial failed placement/test-route logs
are retained: generator blocked rear controls; moved to accessible side wall.
The reception return route was corrected to go around the counter. No old tests
were weakened. Existing certificate-store startup error remains an environment
limitation; parse/resource/test errors are checked separately.

## Manual acceptance and remaining limits

1. Start a fresh visit and follow ordinary clues through SERVICE restoration.
2. Revisit the annex, read drawing/reverse, solve the three-control comparison.
   Check physical control readability, especially at reduced scale.
3. Cross the corridor with actual pursuit, break sight and use each safe route.
   Test caught/retry before isolation; evidence and final choice must survive.
4. Complete E1, then replay E2 with explicit double confirmation. Verify copying,
   sealing and confirmation feedback, sealed irreversibility and no unchosen ending.
5. Isolate; confirm no Round movement, held warning, generator hum or new scares.
   Reduced effects and audio sliders must remain effective. Save/reload before and
   after release, and after ending. Walk to west threshold and inspect resolution.
6. Listen to ending Music bus at zero/mid/full volume. Confirm clean one-shot and
   cleanup on new visit. Review ending typography, original drawing and credits.
7. Repeat using a separate HTTPS-hosted Web export per PHASE6_5_WEB_VERIFICATION.md.
   Verify click-to-unlock audio, mouse capture/focus, keys, pause, sliders, scene
   lifecycle and both endings. Never overwrite the original Pages deployment.

No human listening/playtest or HTTPS browser pass is claimed. Prior Phase 7.5
frame stalls, missing Windows export templates and broader production-art limits
are not resolved here. The final corridor climax relies on the existing threat
and can be avoided with skilled quiet movement, as intended; it is not a scripted
unavoidable chase. No new hardware FPS measurement was made. Final screen uses
text and the drawing rather than voiced/character-animated cinematics.

Acceptance stays PARTIAL until the manual presentation/audio/platform checks pass.

## Final recorded evidence

Native rendered beginning-to-ending route: **136 checks, 0 failures**; ending
screen captured and inspected after its fade. Ending menu and replay exercised.
Both final paths run headless; named route 136/0, private route 132/0.
Isolated Web resource pack: **25 checks, 0 failures**; this is native pack startup,
not browser acceptance. All 47 original reference files match their baseline.
Original repository Git status remains clean. No deployment performed.
