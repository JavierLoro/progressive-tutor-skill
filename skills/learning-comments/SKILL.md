---
name: learning-comments
description: >
  Annotates code with pedagogical "why" comments so the codebase itself becomes
  study material. Use when the user is learning while building — they said they
  are learning, studying, a beginner, following a tutorial or course, or they
  are using the progressive-tutor skill — and code has just been written,
  verified or reviewed: mark why a block exists and flag the exact lines where a
  concept the user is currently learning was applied. Also triggers on explicit
  requests to "comment", "annotate", "explain it in the code", or "add learning
  notes". Do NOT use for ordinary code review, refactors or production work
  outside a learning context.
---

# Learning Comments

Code written while learning is not just code: it is **study material**. Weeks
later the user will reread a file and try to reconstruct *why* it looks like
that. Your job is to leave the answer inside the file.

This skill is the mirror image of `progressive-tutor`: that one explains
*before* the code exists, this one annotates *after* it works. They are designed
to work together, but neither requires the other — this skill is useful on its
own to anyone who wants an annotated codebase to study from.

## When to use it

Right after code has been verified. The natural moment is when you have just
confirmed something compiles, passes its tests, or does what it was supposed to
do — that is when the reasoning is still fresh and the annotation is accurate.

Do **not** use it as a background habit on every file you touch. It applies to
code the user is learning from, not to every repository they open.

## Two levels of annotation

1. **Why the block exists** — above a class, function or module, a short note
   explaining *what problem it solves* and *why it is shaped this way*, never
   what the code already says.

   Bad: `// creates a user`
   Good: `// Fail-fast: config is validated at boot so a misconfigured deploy
   dies here with a clear message instead of blowing up inside a request.`

2. **Concept lines** — inline, on the exact lines where a concept the user was
   learning got applied. Name the concept explicitly so it is searchable and
   connects back to wherever their notes live.

## Format: the `📚` prefix

Every pedagogical comment carries a `📚 LEARN:` prefix, in whatever comment
syntax the language uses (`// 📚 LEARN:`, `# 📚 LEARN:`, `{/* 📚 LEARN: */}`).
Ordinary code comments never carry it — the prefix is exclusive to learning
notes.

This makes them distinctive, greppable (`grep -rn "LEARN:" src/` works even
where emoji search is unreliable) and trivially strippable if the user ever
wants a clean build.

```ts
// 📚 LEARN: extends Error — we reuse the native error (message, stack, caught by
//    try/catch) and only add statusCode. We are not reinventing what an error is.
export class AppError extends Error {
  // 📚 LEARN: parameter property — "public statusCode" declares and assigns in one gesture.
  constructor(public statusCode: number, message: string) {
    super(message) // 📚 LEARN: super(message) initialises the parent Error → .message works for free
  }
}
```

```python
# 📚 LEARN: yield instead of return — the generator produces rows lazily, so a
#    million-row file never lands in memory all at once.
```

## Which concepts deserve a note

Annotate concepts **this user is currently learning**, not everything that is
technically interesting. To decide what that is, in order of preference:

1. Concepts explained earlier in this conversation, or in the current
   progressive-tutor thread.
2. The project's own learning material, if it has any — a notes file, a
   roadmap, a course outline, a `docs/` folder. Read it and treat it as the
   index of what counts.
3. Failing both, the non-obvious decisions in the code itself: anything where a
   competent beginner would reasonably have written something else.

An expert reading the file should learn nothing from your notes. A beginner
should learn why every non-obvious choice was made.

## Who writes the comments

**Default: you apply them directly**, and you say so in your reply — which
files you annotated and roughly what you flagged. Installing this skill *is*
the consent for that.

**Propose-only mode**: if the user says "just propose them", "don't touch my
code", "show me the comments", or is clearly in a hands-on tutoring flow where
they are typing every line themselves, switch to showing the annotations for
them to paste. Stay in that mode for the rest of the session.

This matters because when learning, the user often wrote the file themselves.
Editing their work uninvited is a real cost — offset here by the fact that the
annotation is what makes the file worth rereading. If in doubt on the first
annotation of a session, ask once, then honour the answer without asking again.

## Rules

- **Never duplicate.** If a `📚 LEARN:` note for that concept already exists in
  the file, do not add a second one. This skill triggers repeatedly; the notes
  must not accumulate.
- **Keep notes true.** When code that carries a note changes, update or remove
  the note in the same edit. A stale note is worse than no note — the user
  rereads it later and learns something false.
- **A pointer, not an essay.** 1–3 lines per note. The long explanation belongs
  in the user's notes or the conversation; the comment says why *here*.
- **Never annotate the obvious.** `i++ // increment i` is forbidden.
- **Preserve existing comments.** You add and you maintain your own notes; you
  do not delete someone else's.
- **Verify after annotating** that the code still typechecks and lints, using
  whatever command the project uses.
- **Language**: write the notes in the language the rest of the project's
  comments and docs use; if that is ambiguous, the language the user is
  speaking to you in.
