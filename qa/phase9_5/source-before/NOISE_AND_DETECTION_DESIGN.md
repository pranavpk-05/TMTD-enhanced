# Phase 6 noise and detection

Audio playback is not an AI alert. A scene-local NoiseBus publishes explicit
stimuli with id, position (Vector3), kind, intensity, radius in metres, duration in
seconds, birth time and investigate flag. Current strength is intensity times
remaining lifetime fraction. The actor consumes each fresh ID once, requiring
strength >= 0.25, an allowed kind and distance inside both event radius and its
30 m hearing cap. Events expire and the buffer retains at most 32 records.
World occlusion reduces hearing radius to 55%; it blocks sight outright.

| Source | Intensity / radius / lifetime | Alert rule and countermeasure |
| --- | --- | --- |
| Broken glass body-entry | 1 / 11 m / 3 s | Existing unmitigated hazard emits from glass centre; avoid amber zone or clear from safe edge |
| Loose shelf body-entry | 1 / 16 m / 3 s | Existing unbraced hazard emits at support; brace before approach |
| Running | 0.7 / 11 m / 2 s | Actual velocity > 3 m/s with Run held, no more than once per 0.6 s; walking creates no stimulus |
| Torch winding | 0.65 / 8 m / 2 s | Existing crank signal (0.32 s cadence); wind in protected branches or when out of hearing |
| Reception door | 0.7 / 12 m / 2.5 s | Existing animated toggled signal; protected reception remains safe even when sound is heard |
| Successful generator relay | 1.2 / 35 m event, capped at 30 m / 5 s | Startup pulses every 3 s when listening is possible, stopping once heard. Structural service conduit bypasses ordinary wall muffling; investigation stops above ramp |
| Damaged wire | 1 / 11 m / 3 s, investigate=false | Existing electrical footing hazard remains; not a universal enemy alert |
| Ambience, evidence speech, replay, UI, footsteps of threat | No player alert | Do not indiscriminately feed audio back into hearing |

Hazard warnings append `Noise draws the Round` in the Phase 6 scene. Existing
amber markers and safe-edge controls remain. Mitigated hazards return before
publishing noise. No missing loose-object/floorboard system is invented: Phase 5
actually contains glass, shelf and electrical hazards, and those are the sources
evaluated. Generator and door provide selected mechanical events.

Sight: 10 m and 140 degrees, except near-contact cone exemption inside 1.2 m;
world ray must reach the camera or the player collider. Detection needs 0.6 s of
sustained checks, and pursuit updates the goal only on a successful observation.
After >0.8 s unseen it investigates the last observation, not the hidden player's
current coordinates. Hearing chooses event.position, never player.position.
Protected reception, annex and lower SERVICE reject sight/contact unconditionally.

A spatial generator source reuses the existing temporary door/relay WAV at the
plant room; published pulses therefore have audible source feedback. A missed
pulse at the hearing boundary cannot discard encounter D permanently.

Noise time freezes with narrative inspection/menu, as do perception and contact.
On resume there is 0.8 s grace. Save persists encounter history rather than queued
noise, so old noises cannot magically find a player after reload. Capture/reload
uses safe reception and an eight-second reset. No hearing through the entire
map, flashlight-based detection, threat spawning from noise or random search
teleports are present. Room occlusion and boundary behavior are covered by
runtime fixtures; acoustics and final volume/localization still need human review.
