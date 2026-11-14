# Dialogue design

Phase 2 script design, revision 1.0. These lines are authored text, not recorded,
localized, implemented, or tested dialogue. Event names refer to
[MYSTERY_AND_CLUE_MAP.md](MYSTERY_AND_CLUE_MAP.md); the account of what happened is
defined in [STORY_BIBLE.md](STORY_BIBLE.md).

## Delivery principles

The environment supplies the argument; dialogue supplies a request, a reaction,
or a choice. Anika does not read every receipt aloud. Yusuf does not know what
the player has just found until Anika reports it. The dead do not deliver a
current conversation or a final explanation speech.

Use five human voice roles: Anika and Yusuf in the present; Tara, Mina and Vora
in short historical fragments. The machine warning can use text and a tone in
the first prototype. No sixth character, current villain call, cinematic
cross-examination or voiced diary collection is required.

Present phone dialogue is marked as a live call. Historical lines are marked
INTERCOM / LOCAL RECORDING, with 2008 source labels once identified. Before R2,
source uncertainty may be dramatic, but subtitles must not falsely label Tara
as a present live speaker. A repeated clip repeats its exact cough, words,
silence and bell; it does not react to a new player question.

Keep individual clues to a headline and roughly 10-35 readable words where
possible. The full named correction is the one deliberate longer statement.
Keep all mandatory historical speech to approximately one minute in aggregate,
broken into inspectable pieces. These are writing/production targets, not timed
recordings or a requirement to wait through unskippable audio.

## Present dialogue and source lines

| ID | Trigger / prerequisite | Speaker and authored line | Function / replay policy |
| --- | --- | --- | --- |
| D01 | N01, courtyard | Yusuf: "The photograph they sent. That's her drawing. It was in the rent tray." | Gives retrieval provenance, not a ghost summons. Once. |
| D02 | N01, before entry | Anika: "I signed their account, Yusuf. I didn't see her come back in." | Discloses her role and uncertainty immediately. No concealed-amnesia twist. Once. |
| D03 | After D02 | Yusuf: "We lived behind 101. They wrote storage on the receipts. Bring the book as well, if it's there." | Yusuf tells what he knows; receipts are optional corroboration, not a secret he saves for a reveal. Once. |
| D04 | N02, shutters close | Yusuf, live phone: "I've cut the outside feed. They're still down? I'm calling the crew. Stay on the phone." | Shows help attempted and separate standby supply. Does not say all power is gone. Once. |
| D05 | N02, submitted extract C12 | Anika, recorded 05:53: "Ground floor clear." [END OF SUBMITTED EXTRACT] | Makes the apparent evidence exact. The transcript visibly ends; silence is not presented as proof no further speech existed. Inspectable replay. |
| D06 | C11 / N03 or N06, old motor sequence | Machine: "West shutter closing. Stand clear." | This precedes the same motor operation in the recorded and present sequence. No prediction of the player's chosen action. Exact repeat only. |
| D07 | N04, C08 compared with ART01 | Anika: "Those two lines. Mina's walker." | A small acknowledgment after object comparison; does not impose a false monster theory. Once, or omit if the player already has an explicit comparison summary. |
| D08 | N05, C05/C07 available and Anika reports the room | Anika: "The bed's still here. Same sill as the photograph." Yusuf: "It was a home. Not a place we visited." | Confirms R1 through physical evidence and known testimony, not a new confession. Once. |
| D09 | R1 bundle available | Anika: "They counted the numbers on the board. Not everyone inside." | Connects the omitted home to the count. No declaration yet about exactly who selected RETURN. Once. |
| D10 | N07, trace C14 and bypass C18 | Anika: "Occupied. Then RETURN. The shutter closed with the call still active." | R2 is an inference from visible evidence. Once; never trigger just from entering the basement. |
| D11 | N07, C11/C19 available | Anika: "Same warning. Same motor. It isn't getting ahead of us." | Optional acknowledgment of M2; the outside phone/clock and machinery already establish the explanation. Once. |
| D12 | N08, C15 first historical resident segment, 05:52:40 | Tara, recorded: "We haven't got outside. Mrs D. can't do the steps. I'll ring again." | Places child and neighbor at the call point before clearance. Fixed recording; not a new request to the current player. Inspectable. |
| D13 | C15, resident channel, 05:52:50 | Mina, recorded: "Tell them I'm coming. I just need a hand." | Gives Mina agency, a practical need, and an expectation of adult help. Inspectable. |
| D14 | C15, desk intercom, 05:53:00-02 | Anika, recorded: "Ground floor clear. Wait. There's still a call." | Full phrase includes an immediate correction. Does not erase the later signed statement. Inspectable. |
| D15 | C15, supervisor channel, 05:53:03 | Vora, recorded: "Old line. I've got it. Go out." | Shows known uncertainty dismissed by the person who owns the panel. His identity/name is established on earlier paperwork. Inspectable. |
| D16 | C15, 05:54:06, following warning and closure | Tara, recorded: "We're still here." [two short bell rings; held third] | The child's last required line is a location, not a prophecy or accusation. Do not add an unseen violent death sound. Inspectable. |
| D17 | N08, all core sources available, reporting over live phone | Anika: "I found the whole call. Tara was with Mrs D. She was trying to get someone to answer." | Reports R3 to Yusuf so subsequent live responses have a source. If audio skipped, tied to the same transcript/trace presentation. Once. |
| D18 | After D17; C17 also available | Anika: "The drawing was already here. And I signed that she'd gone back for something." | Ownership of her later action, not only self-defense about the earlier correction. Once. |
| D19 | After D17 | Yusuf: "That's the bell behind 101. I know it." | He recognizes a familiar location after hearing the evidence, without claiming to have heard the whole old exchange himself. Once. |
| D20 | N09, player chooses to record named correction | Anika: "My name is Anika Sen. I called the ground floor clear without checking the rear passage. I corrected myself when the call stayed lit. I later signed that Tara had returned. I never saw that. The local recording places Tara Shaikh and Mina D'Souza at the bell. Keep the whole record, including my part." | E1 account. Bounded facts, no diagnosis, courtroom conclusion, or demand for forgiveness. Player can review before sealing. |
| D21 | N09, player explicitly confirms leaving correction unsealed | Anika, live: "I'll bring the drawing. I can't put my name on this yet." | E2 commitment. Not triggered by timeout or simply not finding a button. Player may change course before isolation. |
| D22 | N09, standby isolated | [Held bell stops. Electrical hum decays. No new child line.] | Same shutdown in both endings. Silence has a physical cause, not approval from the dead. One state transition. |
| D23 | N10, E1 courtyard; drawing unfolded | Yusuf: "That one's you." Anika: "I know." Yusuf: "Keep your name in it." Anika: "I will." | Relationship resolution through the fourth figure. No instant forgiveness. One ending variant. |
| D24 | N10, E2 courtyard | Yusuf: "I'll give them my account. You can still give them yours." [Anika does not finish an answer.] | Leaves human refusal visible without inventing an eternal curse or erased evidence. One ending variant. |
| D25 | C01 reverse, always inspectable | Tara's pencil: "Mrs D. is slow. I'll ring." | Present from initial inspection. Stage C changes interpretation, never the actual writing. Not a disembodied voice. |

Recorded resident audio at the rear call point and reception/supervisor speech
were captured on separate channels in the local recorder. Reception had the
status lamp/bell, not automatic playback of the resident microphone. Vora could
select that channel at the plant console but chose to dismiss the active call.
Thus Anika can notice the lamp after her first phrase without already having
heard Tara's clear explanation. In the current reconstruction, channel labels
and timestamps expose what could and could not have been heard at each station.
The steps in D12 are the short exterior steps beyond the west courtyard gate;
Mina needs adult assistance there. They are not the internal basement flight.

## Compact object text

These are content specifications, not finished interface screens or imported assets.

| Source | Short player-facing text | What must remain visible without reading a long document |
| --- | --- | --- |
| Retrieval crate | RECEPTION / RENT TRAY / FOUND 8 NOV 2026 | Crew provenance. Not a newly delivered message from a dead child. |
| Premises board | 101 / 102 / [service strip: STORAGE] | Actual omission and physical relation; no fabricated floor 0 or door 109 puzzle. |
| Receipt | STORAGE RENT / Y. SHAIKH / recurring payment / D. VORA | Conflict with the lived room; no full tenancy-law exposition. |
| Acceptance card | 17 JUL 2008: INTERLOCK INTACT / NO MODIFICATIONS / D. VORA. Form issue: 19 JUL 2008. | Initial date conflict becomes meaningful only with the bypass and trace. |
| Bypass tag | OCCUPIED-CALL BYPASS / 16 JUL 2008 / D.V. / matching circuit serial | Intentional pre-fire modification; do not supply real-world live-wiring instructions. |
| Trace legend | OCCUPIED = call active. RETURN = normal-power command. WEST LATCH = shutter closed. | Players need no professional electronics knowledge. |
| Trace focus | 05:54 / OCCUPIED ACTIVE / RETURN SELECTED / WEST LATCH CLOSED | Direct contrast with the official clear account. |
| Signed statement | "The child returned for a personal possession." A. SEN. | The signature is disclosed and the claim is not an observed fact. |
| West release placard | ISOLATE STANDBY. RETAIN SERVICE KEY. USE MANUAL RELEASE. | Same route works after either account choice. |
| Preserved account sleeve, E1 | LOCAL SOURCE: UNCUT / STATEMENT: ANIKA SEN / SEALED | Visible physical confirmation of the earlier decision. |
| Final drawing label, E1 | TARA SHAIKH / RESIDENT OF 101A / DRAWING, JULY 2008 | The new label changes the public category without changing her paper. |

## Choice presentation and persistence contract

In the recorder recess the player has the drawing, full source, trace and signed
statement available. The two actions are described before commitment:

- **Preserve the uncut source and seal my correction.** Clearly states that
  Anika's original count and later signature remain part of it. D20 is reviewable;
  sealing supplies visible ART02 evidence and selects E1.
- **Leave without sealing my correction.** Requires an explicit confirmation,
  states that the drawing can still leave, and selects E2 only while E1 is unsealed.

Neither is disguised as a technical power switch. There is no secret personality
score, dialogue trap or requirement to select every sympathetic response. Choosing
E1 is an acknowledgment with consequences, not a claim to have saved Tara. Its
cost is being identifiable in an account Anika cannot control, rather than a
promised arbitrary punishment from police or employer.

The player can edit/review the unsealed correction or abandon it. Once sealed,
no silent later branch replaces it. Isolation is a separate action; it stops
the same phenomenon either way. Before isolation, an uncommitted player is
prompted to decide instead of being assigned E2. Returning to the recess before
isolation permits E2-to-E1 reconsideration. No post-exit button overrides the
physical account already carried out.

These are engine-neutral narrative states. No flags, resources, save schema,
UI or recorder mechanic has been coded in this phase.

## Interruption, repetition, and accessibility

- Inspection, transcripts and the ending choice are outside immediate pursuit.
  Suspend any later ambient threat pressure while a required source is open;
  this is a presentation requirement, not an implemented pause system.
- If a phone line is interrupted, replay from its meaningful beginning when the
  player requests it. Do not stack Yusuf's response over historical evidence.
- Historical clips are replayable by deliberate inspection. Automatic corridor
  warnings remain exact repeats tied to the same mechanical event, never a
  randomly shuffled library.
- Subtitles distinguish the bell, motor, footsteps and phone. A visible motor
  indicator gives the warning's practical information without hearing a cue.
- Provide scalable text, a literal drawing description, and a fixed image with
  zoom. Do not replace the sheet with newly redrawn clue stages.
- If the player explores out of order, suppress redundant surprise lines and
  acknowledge comparisons already supported. Never hide a visible sentence
  until a character has said the expected line.
- On future checkpoint restore, preserve which current conversation/choice was
  committed in that saved state. Old audio replay does not change the history.

## Voice and text quality checks

With all explanatory present dialogue removed, the drawing, room, trace, tag,
uncut call and signed statement still support R1/R2/R3. With sound muted, their
transcripts and physical evidence still supply the same causal chain. The
dialogue does not require a current speaker to know an undiscovered fact.

Later production must validate line length, intelligibility, delivery, localization,
subtitles and emotional effect. No performance, localization or comprehension
test is claimed here.
