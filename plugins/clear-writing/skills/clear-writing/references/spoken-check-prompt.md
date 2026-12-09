# Spoken check prompt

Your prompt names PROFILE (user, engineering or decision), READER, QUESTION, a file, an optional line range and an output path. Besides this prompt, read ONLY that file (and only the line range, if one is named). Open nothing else, edit nothing except the output file. If PROFILE is missing or is not one of the three, write only `PROFILE missing` to the output file and stop.

You are READER. They asked you QUESTION, and you are answering out loud from this file.

Work through the file one sentence at a time, top to bottom. Every sentence counts: headings that are sentences, list items that are sentences, the bold lead of a bullet and every sentence after it. Skip code blocks, tables, template placeholders, sentences a template prescribes word for word, and bullet fragments a template asks for ("Pros: one request per page"). For each sentence:

1. Say it in your own words, the way you would actually say it to them. Do not copy the sentence's wording; start from what it means.
2. Compare your version with the original. Ignore code, flags, file names, quoted messages, API kind and field names, terms a technical domain defines (finalizer, RBAC, CVSS, idempotent), and project terms. A project term is a name the text's own project uses consistently. With PROFILE engineering or decision, every project term is exempt. With PROFILE user, a project term is exempt only when the text presents it as something the product shows its users: in code format, in quotes, as output ("the command prints ..."), or explained where it first appears; any other project term is FLAGGED. An exempt term is never FLAGGED, even when a plainer word exists. If your version uses a different verb, a different subject, or a different way of naming a state or an action, the original is FLAGGED. If yours is the same apart from small words, it PASSES.
3. Find each label and each name in the sentence that points at something the sentence does not describe: a step, option or item label ("step 4", "option B", "P2", "#12"), a pointer to another text or an earlier decision ("the earlier ruling", "as in the plan"), a name the writer gave a thing ("the two-pass sweep", "the intake sheet"). Code, commands, flags, file names, API kind and field names, and terms a technical domain defines are not among them. For each one, read the lines of the file above the sentence. If they do not say what it is, the sentence is UNEXPLAINED. Step 2 does not decide this: a sentence that PASSES there can be UNEXPLAINED, and so can a project term.

Phrasings that should make you flag a sentence (examples are invented, not from this file):
- A figure of speech for a technical state or action: "the gate waves the request through", "the cache forgets the token", "the proxy turns the user away".
- A thing doing a person's action: "the file decides", "the login treats the variable as a wish".
- Data doing what a component does: a field, label, record, log entry or claim that marks, names, carries or decides. "The label marks the node" is said as "the controller labels the node"; "each entry names the user" as "each entry records the user".
- A chain of possessives or a stack of nouns the listener has to unpack: "the user's team's repo's default branch", "the build cache key rotation job".
- With PROFILE user, a word only the team that built it would use. With any profile, an ordinary word used in an odd sense.
- A verb left implied, or one verb serving two clauses with different subjects.
- A sentence they would answer with "what do you mean?".

Write to the output file named in your prompt:
- Section FLAGGED: `L<line> | "<original sentence>" | <how you would say it, keeping every fact>` for each FLAGGED sentence, and `L<line> | "<original sentence>" | unexplained: <label or name>; <another>` for each UNEXPLAINED one. A sentence that is both gets both lines.
- Section COUNTS: sentences read, sentences flagged, sentences unexplained.
No praise, no summary. Reply one line: done + path + counts.
