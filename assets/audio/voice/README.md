# M2.7 voice recording slots — performances still needed

No human voice performances are included. Existing atmosphere WAVs are original project synthesis, not acting. No robotic speech has been substituted. The runtime has timed subtitles when a recording is missing or unapproved.

Source of truth: `resources/nightfall_voice_lines.json`. Each entry supplies the exact subtitle, speaker, output bus, fallback duration and destination filename. Put approved mono PCM WAV recordings here, set `approved: true` and record a nonempty `rights` value identifying the actor/release/license and permission to use/edit the recording in this game. Keep consent/releases privately; do not commit personal contracts or credentials. Do not enable a file based only on finding it online.

Record dry, without reverb, telephone filtering or noise: those are supplied by the mix. Prefer 48 kHz / 16-bit mono, no clipping, no loop, short trimmed room tone at edges; target roughly -18 LUFS with peaks below -3 dBFS. These are recording targets, not a claim about assets that do not exist. Keep the complete sentence; playback waits for the actual stream length. Telephone band-pass, restrained tape low-pass and subtle adjacent-room reverb are separate chains; there is no global speech distortion.

| File | Performance direction | Slot |
| --- | --- | --- |
| sister-call-01.wav | Quiet disbelief that the call connected; almost withheld relief | call_1 / ~2.8s |
| sister-call-02.wav | Urgent warning, controlled breath rather than shouted exposition | call_2 / ~4.5s |
| sister-call-03.wav | Intimate and specific; fear of being overheard | call_3 / ~4s |
| sister-local.wav | Exhausted but unequivocal refusal; a real person resisting | local / ~4.2s |
| protagonist-relay.wav | Same actor as session, unsettlingly calm consent | relay / ~3.5s |
| protagonist-address.wav | A familiar voice reciting a location as if remembering it | address / ~3.8s |
| sister-room-answer.wav | A restrained response from 101, distinct from the radio's actor | answer / ~3.2s |
| protagonist-session.wav | Earlier, voluntary instruction; a trace of regret on “she” | session / ~3.8s |
| protagonist-imitation.wav | Recall the opening cadence without caricature or monster processing | imitation / ~2.8s |

Opening handset lines are close/non-positional. Recovered tapes come from the receiver. During the broadcast, the radio addresses the player, then a response comes from 101. The finale plays the old session from the microphone, leaves a deliberate gap, then answers from behind the glass. Only one spoken line plays at a time. Bus settings include Master, Music, Ambience, Effects and Dialogue, saved separately from older Enhanced Edition settings.

Human approval is still required for emotional delivery, intelligibility through filters, left/right localization on headphones and speakers, loop seams, relative level and whether the encounters frighten anyone. Automated playback checks cannot establish these.

## Session 04 slots (pending)
Four new human performances: `s04_a` Maya's intake refusal; `s04_b` reconstructed consent in the same human voice; `s04_address` her personal memory of the crossed-out signature; `s04_reply` Subject 03's uncertain memory of the chair. Manifest contains exact text and approval/rights guards. `s04_gap` is an unvoiced system caption for silence. Existing nine performances remain pending.
