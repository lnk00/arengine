---
name: next
description: Say what to work on next in arengine and how to start it, from docs/roadmap.md and the code. Use when the user asks "what's next", "next step", "what should I work on", "where was I", "quelle est la prochaine étape", or invokes /next.
---

# What's next in arengine

`docs/roadmap.md` is the only place that tracks progress. The design docs
(`docs/*.md`) say how things work and why, never what's left. The answer is
guidance for the user to implement: explain, don't write the code, unless they
ask for it.

## Gather

1. Read "Next" in `docs/roadmap.md`. If the file doesn't exist yet, say so and
   offer to draft it with the user: ask what the first milestone is, and
   don't create the file until they say yes.
2. Run `git log --oneline -10` and `git status --short` (a repo with no
   commits yet makes `git log` fail; that's fine).
3. Take the first unchecked item in "Next". Check it against the code: if the
   commits or the files show it done, say so, offer to move it to "Done" and
   renumber (every "Next N" reference in the roadmap moves with it), then
   take the following item.
4. Read only the design-doc sections the item points to, and the code it
   builds on, to see what exists and what the names are.

## Answer

About one screen, in this order:

1. **The item**, in a line or two, with what depends on it (why it's next).
2. **Decisions first**: what the user has to choose before writing code
   (where it lives, a convention, an error policy), each with a
   recommendation and its reason. An open question in a design doc that the
   item answers belongs here, with a reminder to close it in the doc.
3. **How it works**: the shape (types, functions, the algorithm in words),
   using the names from the docs. A signature already in a doc can be quoted;
   no implementation.
4. **The trap**: the mistake most likely to stay silent, with a concrete
   input and the wrong result it gives, so a test can catch it.
5. **Tests to aim for**: cases that work and cases that must fail, as short
   lists of inputs.

## Rules

- Recommend, don't survey: one choice per decision, with the reason.
- Don't edit project files while answering. Updating the roadmap is offered,
  not done.
- If the roadmap and the code disagree, say which and what you'd change.
