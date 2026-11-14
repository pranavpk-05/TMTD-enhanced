# Temporary Phase 6 cues

Eight newly authored synthesized mono WAV files, 22,050 Hz / signed 16-bit PCM.
There are no recorded voices or sampled third-party assets. Short decaying tones
serve as functional placeholders: listening (distant inspection), investigating,
searching, pursuing, lost, cooldown (resolution), attack (reach warning), step.
Step is approximately 0.18 s; state cues approximately 0.45 s. These are functional
cues, not the final soundtrack or production footstep recordings.

Round.tscn owns separate spatial Footsteps and Cue players, attenuating over
24/30 metres. The director chooses state cues; the actor schedules movement steps.
Captions carry necessary meaning for players who cannot distinguish the tones.
Native/headless tests confirm state audio starts; no listening or mix approval is
claimed. Phase 7 should replace these files and the coat/head/arm proxy while
preserving their roles, cadence, cue lead time and collision/interaction rules.

The generator source uses a separate spatial player reusing the existing
assets/audio/slice/door.wav as a relay proxy. Three-second startup pulses stop
once the Round actually hears one; no final generator recording is claimed.
