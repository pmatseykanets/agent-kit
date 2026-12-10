# Classify prompt

Your prompt names a directory. Read `chat-candidates.jsonl` in it. Open nothing else. Write only `chat-verdicts.jsonl` in the same directory.

Each line of the input is one candidate: a `phrase` a person quoted back to a coding agent, the `sentence` the agent wrote it in, the text of the same reply before that sentence in `context`, and the person's whole message in `remark`. The fields `asks_meaning` and `wording_word` are hints from a word search; they are often wrong.

Decide for each candidate whether it is a catch. A catch is a quote the person could not follow as written, or whose wording the person objects to. The remark asks what the quote means, asks the agent to explain, elaborate on or define it, calls it unclear or odd, says a person would not put it that way, or offers other words for it.

It is not a catch when the person understood the quote and replies to what it says. The remark answers a question the agent asked, agrees or disagrees with the claim, makes a decision, adds a fact, or asks about the subject and not about the words.

When the remark could be read either way, it is not a catch.

Invented examples:

| sentence | remark | catch |
|---|---|---|
| The broker parks the ticket until a clerk is free. | what does "parks the ticket" mean? | yes |
| This follows ruling W3. | elaborate on "ruling W3" | yes |
| Should the export include archived rows? | "include archived rows" - yes, always | no |
| The retry cap is five attempts. | "five attempts" is too low for the batch jobs | no |

For a catch, name one class. Use the first that fits:

- `undefined label`: a label, number or reference the text does not explain (a step name, an item number, "the earlier ruling").
- `coined term`: a name the agent made up for a thing, which the reader has not been given.
- `figure of speech`: a metaphor or a person's action standing for a technical state or action.
- `internal word`: a code name or team word used where the reader needs the plain one.
- `compressed fragment`: a clipped note that leaves out the words a sentence needs.
- `empty contrast`: "not X but Y", "X, not Y" where nobody claimed X.
- `unclear sentence`: a whole sentence the person could not follow, with none of the above.
- `other`: a wording objection that fits none of these. Say which in `note`.

Write one line per candidate, in input order:

```
{"id": "<the candidate's id>", "catch": true, "class": "coined term", "note": "<a few words, or empty>"}
```

For a candidate that is not a catch, `class` is an empty string. Never copy the sentence or the remark into the output.

Reply with one line: the number of candidates, the number of catches, and the output path. Quote no text from the file in your reply.
