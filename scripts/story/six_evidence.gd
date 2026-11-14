extends RefCounted

# Additional witnesses to the same 2008 event; never replaces Tara's evidence.
const PORTRAITS = {
	"mathew": preload("res://assets/story/portraits/mathew.jpg"),
	"mishal": preload("res://assets/story/portraits/mishallll.jpg"),
	"pranav": preload("res://assets/story/portraits/pranav.jpg"),
	"sheethal": preload("res://assets/story/portraits/sheethal.jpg"),
	"zia": preload("res://assets/story/portraits/zia.jpg")
}
const ENTRIES = {
	"board": ["mathew", "RECEPTION / album index: Mathew, Mishal, Pranav, Sheethal, Zia; sixth signature: 'behind the lens'. Mathew: 'One smile and she'll say yes.' Sheethal: 'Try listening first.' Mishal's room is absent from this register, just as Tara's home is. These are different rooms, erased by the same storage designation."],
	"sealed": ["mishal", "Mishal's envelope: 'My room is beyond the sealed service partition, not Tara's 101A. All five of you have eaten here. Don't let a plan tell you I wasn't here.' Compare his address with Pranav's circuit note and the annex negatives."],
	"photo": ["mathew", "A separate album leaf, beside Yusuf and Tara's original print. Mishal: 'Another conquest?' Mathew: 'She said no. We talked instead.' Pranav: 'Finally, a conversation without an audience.' Behind Mathew's shoulder, a service partition interrupts the corridor. The photographer has circled it."],
	"note": ["sheethal", "Sheethal to Mathew: 'You don't have to be funny every time you're afraid.' His reply: 'I don't know who I am when nobody laughs.' Later, in different ink: 'Stay. We'll find out.' She kept both notes, not just the promise."],
	"warning": ["pranav", "Pranav's inspection print: 'Mishal's partition shares the occupied-call branch. SERVICE fuse in 102, insulated link in 101. Fit both, select SERVICE. Never bridge RETURN. My attempt to restore supply did not release the occupied rooms.' This corroborates the plant trace; it does not excuse Vora's bypass."],
	"trace": ["pranav", "Negative 03: Pranav enters maintenance as the occupied call remains active. Negative 04: Mathew turns toward Sheethal, then Mishal's partition. Their rescue attempt overlaps Tara and Mina's unanswered call. The photographer's sequence records the same failure, not another cause."],
	"replay": ["zia", "Zia's security note: 'I muted the public channel so Vora wouldn't hear where we were hiding Mishal. I thought the local call would still reach reception.' The silence first looks like complicity. Compare the full local recording before deciding what she knew. Her choice concealed a resident; it did not make the route safe."],
	"staff": ["zia", "Zia retained Anika's uncut words: 'Wait. There's still a call.' Her private direction to the others was the handrail route, not the recorded clearance. She concealed Mishal's address to protect his home and then could not reach him. Neither woman's incomplete account cancels the other."],
	"annex": ["sheethal", "Sheethal's archive sleeve: 'Tara's drawing must stay with her father. Our negatives belong beside it, never over it.' Mathew's promise: 'No more performing. We'll leave together.' The photographer wrote: 'The silhouette is closer in every print. It appears on film before we see it in the corridor.'"],
	"archive": ["sheethal", "Inside the original-negative sleeve: 'Mathew was right. Someone has to remember. If anybody finds these photographs, please don't let this place forget us.' The photographer returned to Mishal's sealed room for this roll and disappeared. Sheethal preserved the recovered sleeve. The prints change; the original frame numbers do not."],
	"log": ["pranav", "Pranav compared the late acceptance form with Mishal's rent envelope. A residential feed was labelled STORAGE. The six had investigated the discrepancy before the evacuation; their photographs now corroborate the older residents' evidence."],
	"map": ["mathew", "Mathew's final inscription: 'To the girl who made a playboy believe in forever. I'm sorry I couldn't keep my promise. If this building remembers anything, let it remember that I loved you.' Compare Mishal's address, Pranav's trace and Sheethal's negatives to preserve the six beside Tara and Mina."]
}

static func inspect(flow: Node, id: String) -> void:
	if not ENTRIES.has(id) or flow.hud.modal.is_empty():
		return
	var entry: Array = ENTRIES[id]
	var memory: Dictionary = flow.get_node("Memories").state
	memory["six_" + id] = true
	var extra: String = entry[1]
	if id == "sealed":
		if flow.torch.acquired and flow.torch.switched_on and flow.torch.charge > 0:
			memory.six_address = true
			extra += "\nTorch grazing the paper reveals: WEST PARTITION / OCCUPIED. Address recorded."
		else:
			extra += "\nPencil has indented this paper. Close it, light your torch and inspect again."
	if id == "archive" and memory.get("record", false):
		memory.six_negatives = true
	if id == "map":
		if memory.get("six_address", false) and memory.get("six_trace", false) and memory.get("six_negatives", false):
			memory.six_reconstructed = true
			extra += "\nSequence secured: occupied call; attempted restoration; rescue; return for negatives. The Round borrows appearances from altered prints. The originals corroborate the call. A new print describes Anika holding that same camera today: the imprint is learning the present, not proving a previous life."
		else:
			extra += "\nStill needed: torch-read sealed address, plant trace, powered archive recording. You can return to compare; no evidence is consumed."
	flow.hud.description.text += "\n\n" + extra
	flow.hud.picture.texture = PORTRAITS[entry[0]]
	flow.hud.picture.custom_minimum_size.y = 150
	flow.hud.picture.show()
	flow.get_node("Memories").persist()
