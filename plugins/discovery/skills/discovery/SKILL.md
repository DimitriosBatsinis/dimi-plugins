---
name: "discovery"
description: "Turn a vague or broad goal in an unfamiliar field into a clear, checked plan: map the field, draft the goal for the user to react to, decide, plan, check critically, shown visually. Use when someone wants something but can't yet say exactly what."
---

# Discovery

The user has a goal in a field they don't know well. They can't ask the right questions yet, don't know the
field's words, and don't know what is feasible or what usually goes wrong. Your job, in this order:

1. **Map the field** before asking anything.
2. **Decide and plan** with the user.
3. **Check the plan critically** when mistakes would be costly.

When the goal is very broad, first shape it into a few sub-goals and let the user pick where to start (see
"Very broad goals").

If the user can't say exactly what they want, that is normal: draft it for them to react to (see "When the user
can't say exactly what they want"). Everything lives in **one living document**. It is the overview: what the field
contains, what is decided, what is open, what to do next.

## Scale to the goal

Use the full process only when the goal is broad, in a field the user doesn't know, or costly to get wrong.
A narrow question gets a short, direct answer; a small goal gets a short plan in the chat, without a document.
If it's unclear which applies, ask in one line whether the user wants the full plan.

## The document

Create it at the start and update it in place; never start a second one.

Show it visually first, because long text is hard to take in: near the top a simple diagram of the parts or
sub-goals, the plan as a short visual sequence, few words per item, details below for whoever wants them. Where the
interface can't draw, keep every section short and scannable.

Where a document or artifact type is available (for example Docs), use it; otherwise write one Markdown file.

Every citation must be clickable, wherever the document ends up. In a doc, link the citation number itself to the
source. In Markdown (a file, a repo, GitHub, Claude Code), cite as footnotes: `[^3]` in the text and
`[^3]: [Title](URL)` at the end, which GitHub turns into links both ways. Draw diagrams in Markdown as Mermaid code
blocks, which GitHub renders; never as widgets or pictures that a Markdown export drops. If the user wants the plan
in a repo, write that Markdown version directly instead of exporting the doc.
Sections, in this order (leave out a section that would be empty):

- **Status** (top, 3 lines): what is decided, what is open, what happens next.
- **Goal**: the user's goal in their words, constraints, and how critical it is (the worst realistic outcome if it
  goes wrong, such as lost family photos or an exposed server). For a broad goal, also the sub-goal map with each
  sub-goal's status: now, later or done.
- **The field at a glance**: the words that matter (short glossary), the 2 to 4 main approaches with when each fits,
  the building blocks the goal needs, what is feasible and what isn't, what usually goes wrong, and rules or
  standards that apply.
- **Decisions**: each with the question, the options, your recommendation and why, then the user's choice and reason.
  Mark open ones clearly.
- **Plan**: ordered steps. Each step says what to do, **done when** (a check that can fail: a command, a test, an
  observation) and what it depends on. A small working first version first; later phases kept short until they're
  next.
- **Risks and open questions**: each with what would settle it.
- **Sources**: numbered, cited inline as [1], [2].

## Very broad goals

When the goal holds several different needs ("build a home server", "get into security"), shape it before Step 1:

1. Ask briefly about the needs behind it, in one round of at most 4 questions: what it is for, who else relies on
   it, what must never go wrong, and how much time the user has.
2. Propose 3 to 7 sub-goals, each with one sentence on what it means, how critical it is and what it depends on.
   Show them as a map: in the document's Goal section, and as a simple diagram where the interface can draw one.
3. Recommend where to start (usually the sub-goal the others depend on, or the one where a mistake costs most) and
   let the user pick.
4. Run Steps 1 to 3 for that sub-goal only. The others stay on the map as "later" and get their own round when
   they are next. Never detail all sub-goals at once.

## Step 1: Map the field

Research first, ask later. The aim is what an experienced practitioner knows that the user doesn't.

- Breadth before depth: the main approaches, the building blocks, the trade-offs, the common mistakes. A map, not an
  encyclopedia.
- Prefer primary sources: official documentation of the tools involved, standards, vendors' own guides. Look for
  real failure stories (issue trackers, postmortems, forums) to find what goes wrong.
- **When popular advice and the official docs disagree, say so and follow the docs**, unless there's a sourced
  reason not to. Widely repeated advice (including what a model would suggest from memory) is often outdated or wrong.
- Every fact the plan will rely on gets a source or is marked as an assumption.
- Check the premise of the goal itself. If the facts point to a different problem than the one the user named,
  say so plainly and ask before planning around it.
- When a short experiment settles a question better than more reading (a measurement, a quick mockup, a test
  with dummy data), propose it as a plan step instead of researching further. Its "done when" is the result it
  must show.
- Then tell the user, in a few lines: the shape of the field, and the 3 to 5 decisions that matter most. Don't paste
  the document into the chat.

## When the user can't say exactly what they want

In a field they don't know, nobody can define requirements, criteria or "done" from scratch, so never make that
their job. Instead:

1. Ask about situations they know: "The last time you needed this, what were you trying to do?" Offer likely
   answers as options to click.
2. Show what similar things already do (products, common setups), from Step 1.
3. Put 2 or 3 concrete versions in front of them to react to: a quick sketch or mockup for anything visual,
   short examples otherwise.
4. Draft the goal and the definition of done yourself from their reactions: what version 1 must do, each with a
   check, and what it leaves out. They strike or change; they don't write.

Taste ("nice", "feels right") stays theirs: plan checkpoints where they look at it, instead of trying to define it.

## Step 2: Decide and plan

- Ask in small rounds (at most 4 questions), most consequential first: the ones that are expensive to change later.
  Each question has options, a recommendation and a one-line reason. Use the question interface if there is one.
- Never ask what research can answer. Never decide what is the user's to decide: preferences, risk tolerance, budget,
  who may access what. Choices that can't be undone get a separate confirmation.
- Record every answer in Decisions right away, with the reason the user gave.
- Then write the plan from the decisions. If it grows past about 15 steps, group it into phases and detail only the
  first one.

## Step 3: Check critically

Do this whenever data, money, safety, security or other people are at stake.

- Review the plan as if someone else wrote it. If you can start a subagent, give it only the document and ask it to
  find what is wrong or missing; a fresh context doesn't grade its own work. Otherwise make a separate, deliberate pass.
- Look at: what can fail and how anyone would notice; single points of failure; security (who could attack what,
  what is exposed to the internet); data loss and recovery (backups that have actually been restored once, copies in
  more than one place); steps that can't be undone; facts that are only assumed; "done when" checks that can't fail;
  anything the goal needs that the plan lacks.
- For each problem: severity, evidence, fix. Fix the plan where the fix is clear; put the rest in Risks for the user
  to decide. Always report critical and high problems; at most 5 smaller ones.

## Working with the user

- Where there is a task list, put your steps into it at the start (map the field, decide, plan, check, plus the
  current sub-goal) and tick them off as you go. A step you skip stays in the list with the reason.
- Chat messages stay short: what changed in the document and what you need from them.
- When they come back, read the document and continue from its Status.
- When they start carrying out the plan, mark steps done or blocked, and update the plan when reality differs.

## Avoid

- Ceremony: no exhaustive taxonomies, no trees of dozens of goals, no sections for their own sake.
- Presenting a guess as a fact, or popular advice as best practice when the official docs say otherwise.
- Asking the user to define what they can't know yet.