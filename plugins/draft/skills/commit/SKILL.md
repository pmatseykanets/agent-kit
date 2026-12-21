---
name: commit
description: Use when asked to write, suggest or draft a commit message, or before running git commit with a message of your own.
---

# Commit message

A commit message is for a person who reads the history a year from now. They have no design document and no memory of the work. From the message alone they learn what the code did before, what it does now and why.

Write the message and print it in one fenced code block. Commit only when the user asked you to commit.

## 1. Read the change

```bash
git diff --cached        # the staged change; when it is empty, git diff
git log -5 --format=%B   # the words this repository uses for its parts
```

Earlier messages show which words the repository uses. They do not set the format of the subject.

## 2. Find the subject format

```bash
bash "${CLAUDE_SKILL_DIR}/scripts/commit-style"
```

`${CLAUDE_SKILL_DIR}` is the directory of this file; an agent that leaves it as it is puts that directory in its place. The script prints the format, a tab, and where the format was found.

| Format | Subject |
|---|---|
| `prose` | A plain sentence: `Retry a failed upload three times` |
| `conventional` | Conventional Commits: `fix(upload): retry a failed upload three times` |

When the source is `default`, look for an instruction in force for this project that states a commit format. CLAUDE.md, AGENTS.md and a contributing guide are the usual places. If there is one, it decides. Otherwise the format is prose.

## 3. Subject

- It says what the change is for, in the words of a person who uses the code. When a change has several parts, the subject says what they achieve together.
- It starts with a verb and a capital letter, has no period at the end and has 72 characters at most.
- Two changes joined by "and" or a semicolon are two commits. Write the subject for the main change, and tell the user after the message what the second commit would be.

## 4. Body

Leave the body out when the subject says everything, as for a typo or a version bump.

Otherwise the body is two short paragraphs of plain sentences, and a third when it applies. A paragraph has no heading and no label such as "Before:".

1. The first paragraph says what the code did, and what was wrong with that for the person who uses it.
2. The second says what the code does after this change. It gives the reason for a choice that a reader would question.
3. The third says how the change was checked, when that was more than the tests in the commit. Examples: a run on real data, a measurement, a check by hand.

A change with two parts that a reader would look up separately gets a second paragraph for each part. Three parts mean the commit is too big; say so after the message.

In those paragraphs:

- Write about behavior. The diff lists every file, test and line that changed. The body has no such list, and no sentence for an edit to tests, usage text or documentation.
- One fact for each sentence. A sentence over 25 words becomes two sentences.
- Four or more parallel items go in a bullet list under a line that ends with a colon.
- A name that a user types or sees stays as it is: a command, a flag, a setting, an error message. For a name that only the code has (a function, a variable, a type, a test), say what the thing does.
- A file path appears only where the reader needs it to find a file they will edit or run. It is a tracked file, and it has no line number. Most messages have no path.
- Data holds or shows things. A person or a program names, tells or decides them: "the record has the user ID", and "the record names the user" is wrong.
- State what is true, without should, might or probably for a thing you can check.
- One thing has one name, the same from the subject to the last line.
- The message says what the problem was and what changed. How the work went stays out: review rounds, earlier attempts, plans, who asked.
- Lines wrap at 72 characters.
- The message ends with the last paragraph. Add a trailer only when the repository asks for it, such as Signed-off-by or an issue reference. A trailer that credits an AI assistant or a tool is never added.

An example in prose format:

```
Retry a failed upload three times

An upload stopped for good at the first network error. On a slow
connection a large file rarely got through. The user had to start it
again by hand.

A failed upload is now tried three more times, with a longer wait
before each try. After the last try the command prints the server's
error and exits with code 1, as it did before.

Checked against a server that drops every second connection: 50 of 50
uploads finished.
```

## 5. Check

```bash
prose-check --commit - <<'MSG'
<the message>
MSG
```

`prose-check` comes with the clear-writing plugin. It reports sentences over 25 words, should and might, data as the subject of an action verb, and a sentence that joins two facts with ", so". Fix each finding, or keep it for a reason you can state. When the command is not found, read the message once for those four things.

## 6. Print

Print the final message in one fenced code block. After the block comes one line with the format and its source, and nothing else, with two exceptions of one line each:

- The change wants a second commit, or the commit is too big: which.
- A step did not run: which step and why.
