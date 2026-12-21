---
name: clear-writing
license: MIT
description: Use when writing or revising prose another person reads - commit messages, issues, PR descriptions and review comments, security advisories, validation docs, decision documents, designs, release notes, docs, issue replies - or when another skill says "follow clear-writing". Checks that every sentence reads the way a colleague would say it, keeps technical terms exact, and removes AI tells.
---

# Clear writing

Sentence rules, a compact list of AI tells and the checks that enforce them. A calling skill sets the format (sections, length, template); this skill covers the sentences inside it.

**The calling skill wins.** When the calling skill's rules differ from this skill's, follow the calling skill. That covers what it allows (passive voice, bold labels in its template), what it forbids (function names in a commit body), its length limits and the order of its sections. Text its template prescribes (a heading, a fixed opening phrase) is kept as written.

## Profiles

The calling skill picks one. Without a caller, pick the one whose reader matches.

| Profile | Artifacts | Reader | Question the reader asks |
|---|---|---|---|
| user | release notes, docs, help text, highlights, issue replies, the release-notes part of an advisory | runs the product, has not seen the code | what changed for me, when does it affect me, what do I do? |
| engineering | commits, issues, PR descriptions and review comments, security reports and advisories, validation docs | an engineer with the repo | what was wrong or missing, what changed, how do I check it? |
| decision | decision documents, designs | an engineer or manager who must choose | what are the options, what does each cost, which do you recommend and why? |

**user:** no internals (code paths, function names, design history). Say what stayed the same only in one clause, and only where the reader would otherwise assume it changed. Name things with the product's own words: the text the command prints, the label in the UI.

**engineering:** mechanism and code names are fine where the calling skill allows them. The problem or the prior behavior comes before the change. Facts, not framing; severity stated literally ("any authenticated user can read the Secret", not "critical"). A security report for the security team states the affected versions, the preconditions, the impact and the smallest repro. A public advisory follows its own skill, which may leave out how to exploit.

**decision:** every option gets its cost in the same terms as the others, and the recommendation states its reason. A rejected option a reader would weigh is content, not a staged alternative.

## Technical terms stay exact

The rules below apply to the sentence around a term, never to the term. Never touched:

- code, commands, flags, file names, error and log text, quoted messages;
- API kind and field names (`PersistentVolumeClaim`, `spec.storageClassName`), with their own spelling;
- terms a technical domain defines: finalizer, informer, RBAC, OIDC, SCIM, CVSS, TOCTOU, idempotent, reconcile, underscore, gate;
- terms the project defines in its code or docs ("release train", "safe mode"). Keep the project's exact name; when the reader may not know it, explain it once, where it first appears. With the user profile this covers only terms the product shows its users; vocabulary internal to the code stays out.

A rule that seems to ask for a plainer word for one of these does not apply. Plain language means plain sentences, not vaguer terms: "the finalizer blocks deletion" stays; "the cleanup hook stops it going away" is worse.

## Sentence rules

Rules 1, 2, 4 and 5 apply to sentences. Bullet fragments and table cells that a template asks for ("Pros: one request per page") are held to the other rules: 3, 6-9, and 10 where it applies.

1. **Say it out loud.** Every sentence is one you would say, as written, to the reader who asked the profile's question.
   - No: "Cache invalidation on credential rotation is now performed." Yes: "Rotating a credential now clears the cache."
2. **Concrete subject, everyday verb.** The subject is a command, a file, a resource, a user, "you". The verb is one people use: shows, lists, refuses, fails, creates, deletes, keeps, waits.
   - No: "The login treats the variable as a wish." Yes: "Login ignores the variable when the flag is set."
   - **The component that acts is the subject.** When a component sets, reads or checks data, the component is the subject and the data is the object. Data does not mark, name, carry, tell or decide anything, whether it is a field, key, label, flag, record, log entry, claim, message, URL or request. Say what it holds or shows, or what the component does with it.
   - No: "A new `managed` field marks it, and only the controller sets that field." Yes: "The controller creates it with `managed` set to true. Only the controller can set `managed`."
   - No: "Each audit entry names the agent." Yes: "Each audit entry includes the agent."
   - No: "Each request names the tenant and the queue." Yes: "Each request has the tenant and the queue in its URL."
3. **Name a state with its real name**: the word the system prints, or its API or field name. Never a figure of speech.
   - No: "the webhook waves the request through." Yes: "the webhook allows the request."
4. **One idea per sentence**, about 25 words. A sentence a few words over that still sounds like speech stays; prose-check reports it and you decide. Say what happens, then when.
   - No: "Failure on missing CA with hostname mismatch produces an error." Yes: "The command fails when the server's certificate is for a different host."
   - Split by regrouping the facts, not by repeating one opening ("This applied to X. It also applied to Y. It also applied to Z."). Four or more parallel items go in a bullet list where the caller allows one, or in one sentence after a colon.
5. **No implied verb, no shared verb.** Each clause has its own verb; one verb never serves two clauses with different subjects.
   - No: "It revokes the tokens the command could not." Yes: "It retries the revoke for the tokens the command could not revoke."
6. **No noun stacks or possessive chains.** One possessive is fine; two in a row is a chain.
   - No: "the build cache key rotation job", "the user's team's default branch." Yes: "the job that rotates the cache key", "the default branch of the user's team."
7. **One name per concept** across the whole text. No coined terms and no synonyms cycled for variety.
   - No: "the API key ... the issued credential ... the generated secret" for one thing. Yes: "the API key" every time.
8. **should and might only where they mean something.** A known fact is stated as one. Real uncertainty, an expected result not yet checked ("the page should load"), and requirement language (RFC 2119 "SHOULD") keep them.
   - No: "The command should fail with exit 10" when it does. Yes: "The command fails with exit 10."
9. **Check every condition.** Each when, if, only, unless and except is read in the source that decides it (code, docs, the issue) before it goes in. Drafts carry conditions that read fine and are wrong.
   - A sentence saying "only when the flag is set" is wrong if the code also does it when the variable is set.
10. **The text stands alone.** No paths on the writer's own machine (`/Users/<name>/...`, scratch directories under `/tmp`), unfiled drafts, plan labels, review rounds or "as discussed". Inline the fact instead. Repo file names, and paths the product itself documents (`~/.kube/config`), are fine where the caller allows them.
    - No: "As agreed in the design (part 4a)". Yes: "Login keeps the SCIM attributes."

**Length.** A rewrite stays inside the caller's length limit. When following the rules adds words, cut a fact the reader does not need, and name the cut when you hand the text over. A fact a rewrite dropped by accident goes back in.

## AI tells

Condensed from humanizer 3.1.0 (MIT; based on Wikipedia's "Signs of AI writing"). The full humanizer skill, if installed, has the examples; use it for long prose such as blog posts and talks. When humanizer's version changes, compare its patterns with this list and take over what fits.

**Act on one sighting:**

- Data as actor: a field, key, label, record, entry, message, URL, request or claim that marks, names, carries or decides, where a component does the action ("the label marks the node", "each entry names the agent", "each request names the queue"). Make the component the subject, or say what the data holds or shows (rule 2). Another verb of speech in its place ("spells out", "states", "identifies") is the same tell.
- Not X but Y: a contrast whose negative half nobody claimed ("not just a fix, it's a guarantee"), also split across sentences ("This does not mean X. It means Y.") or clipped ("..., no guessing"). State the point. Keep a contrast that corrects a belief the reader holds.
- One-line closers and dramatic fragments: "That is the real win.", "Read that again.", "Let that sink in.", "No guessing. No drift.", one word in ALL CAPS. Cut, or merge into a sentence with a fact.
- Sayings that sound deep: "at its core", "the real question is", "X is the language of Y". Write the specific claim.
- Staged run-ups: "Let's dive in", "Here's the thing", "Honestly?". Start with the point.
- Arguing with no one: "This isn't about X", "A tempting approach would be" for an option nobody raised. Cut the defense; keep an objection the text attributes and an option the reader would weigh.

**Act on their own:**

- Forced triads: three items where the meaning has fewer.
- Several sentences in a row with the same opening, where merging them reads better. A repeated opening kept on purpose stays.
- Overused AI words: actually, additionally, align with, bolstered, crucial, deep dive, delve, enduring, enhance, garner, gate (figurative only), highlight (verb), interplay, intricate, key (adjective), landscape (abstract), meticulous, pivotal, quietly, robust (figurative only), showcase, tapestry, testament, underscore (verb), valuable, vibrant.
- Inflated significance: "marks a pivotal moment", "plays a key role", "the future looks bright".
- Vague links where the source gives the relationship: "associated with", "tied to". Name it; when the source does not say, keep the vague words. A technical "the ServiceAccount associated with the pod" stays.
- Shallow -ing riders: ", highlighting...", ", ensuring...". Keep the fact.
- Sales language: rich (figurative; "rich text" stays), profound, exemplifies, commitment to, nestled, groundbreaking, renowned, diverse array, seamless (figurative), powerful (figurative).
- Borrowed authority: "experts argue", "observers have cited", a list of outlets, with no source the reader can follow.
- Avoiding is, are and has: "serves as", "boasts", "features".
- Bold as decoration, bold-label lists, title-case headings, emoji, a rule between every section.
- Chat residue in text that stands alone: "I hope this helps", "Great question", "Would you like...", "Want me to...?". A sign-off on a reply or comment is normal.
- Guesses filling a gap with no source: "she likely grew up", "it is believed", "based on available information". Uncertainty the writer can back ("the likely cause is the expired cert") stays.
- A heading repeated as the first sentence.
- Writing about the document instead of its subject: what it replaced ("was added to replace"), how it was put together ("compiled from", "anything unconfirmed is flagged"). A caveat that changes what the reader does stays ("not verified on Windows", "affected versions unconfirmed").
- Re-explaining what the reader already knows in a reply; lead with the answer.

**Act only with other tells nearby** (humanizer marks these weak alone):

- Dashes as the connector everywhere. Use the dash the calling skill or repo allows; otherwise a period, comma, colon or parentheses.
- Stacked qualifiers: "could potentially", "might arguably".
- Hyphenated pairs after the noun: "the report is high-quality". Words always spelled with a hyphen (read-only, built-in, third-party) and domain adjectives (cluster-scoped, short-lived, air-gapped) keep it.
- Passive voice that hides who acts.
- Curly quotes where the format uses straight ones.
- One sentence describing the page: "the table below compares".

Leave a watched phrase alone inside a quotation, a title, a proper name, or text that discusses the phrase.

## Checks

Run them in order on the final draft. Write the draft to a file first (a commit message or a draft shown only in chat goes to a temporary file), and run every command from inside the repo the text is about, so prose-check finds that repo's names file. `<skill dir>` below is the directory that holds this SKILL.md.

1. **Self-check.** Read every sentence aloud as the profile's reader would hear it. Check it against the sentence rules and the tells. Rewrite each sentence you would say differently.
2. **prose-check.** `bash <skill dir>/scripts/prose-check <file>`. It reports sentences over 25 words, should and might, data as the subject of an action verb ("the field marks it", "the entry names the agent"), anything but a person that names something ("the preview names the cluster"), a sentence that joins two facts with ", so", and two names for one thing. The name pairs come from the repo's `.agents/prose-names` (see Names file); without one it prints that the name check was skipped. For a commit message add `--commit`: git's comment lines and the trailers are not read, and a sentence that lists items after a colon may have 40 words. A file named `-` is read from standard input. Findings are advice: fix each, or keep it for a reason you can state.
3. **Spoken check**, when the calling skill asks for it (never for commit messages). Launch one fresh subagent on a fast model (Sonnet in Claude Code) with this prompt:

   > Read <absolute path of <skill dir>/references/spoken-check-prompt.md> and follow it. PROFILE: <user, engineering or decision>. READER: <the profile's reader>. QUESTION: <the profile's question>. File: <draft path>. Lines: <start>-<end>, only for part of the file. Output: /tmp/spoken-check-<slug>.md.

   Without a subagent tool, follow that prompt yourself as a separate pass, reading only the draft.

   A file with parts for different profiles gets one launch per part, each with its line range and that part's PROFILE, READER and QUESTION.

   Rewrite every FLAGGED sentence, or keep it for a reason you can state. A flag on a correct technical term, or on a fragment a template asks for, is dropped. With the user profile, a flag on a word only the team uses stands.

   A line that says `unexplained:` lists labels and names the text never says the meaning of. For each, say what it is where it first appears, or write the fact in its place (rule 10). Keep one as it is only when the repo's code or docs define it and the profile's reader has the repo.
4. **Fix, then run prose-check again.**

## Names file

`.agents/prose-names` in a repo lists the terms that have one right name there. One pair per line: the forms to use, a tab, the forms to avoid, with `|` between forms. Lines starting with `#` are comments.

```
config directory|config directories	config dir|config dirs
sign in|signs in|signed in	log on|logs on|logged on
```

Add a pair when the same thing keeps getting two names in that repo's text. The file may stay untracked: a worktree finds the one in its main checkout. `--names <file>` uses another file.
