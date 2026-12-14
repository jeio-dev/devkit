---
name: writing-practice
description: Read before drafting or editing any CLAUDE.md, AGENTS.md, CODING_STANDARDS.md, .devkit/tracker.md, skill, or doc an instructions file points to, even a short one from the user's own list - it checks each line for pointers, duplicates, no-ops and lines that belong in another file. The writing guide for documents an agent reads: context pointers, the two loads, the information hierarchy, completion criteria, leading words and pruning. Loaded by Devkit's debrief to word and prune the lines it proposes.
---

# Writing practice

Ported from Matt Pocock's `writing-for-agents` skill (MIT); see [NOTICE](../../NOTICE).

Reference for writing any document an agent consumes: a skill, the instructions file, `CODING_STANDARDS.md`, `.devkit/tracker.md`, a doc reached by a pointer. The packaging differs; the writing does not: the same levers make each one predictable, since the agent takes the same _process_ every run rather than producing the same output.

When the document is a skill, read [skill-mechanics.md](skill-mechanics.md) for frontmatter, invocation choice and router skills.

## Contents

- Steering files
- Context pointers
- The two loads
- Information hierarchy
- Steps and completion criteria
- When to split
- Leading words
- Pruning

## Steering files

Each file has one job; a line belongs in the file whose job it is. Before keeping a line, ask which file's job it is, and move it there.

- **The instructions file** (`CLAUDE.md` or `AGENTS.md`; in Devkit, `instructions` in `.devkit/config.yml`) is read every turn, so it holds pointers and little else: one line per pointer. In Devkit, add lines outside the `## Devkit` block, which devkit-setup owns.
- **`CODING_STANDARDS.md`** holds judgement rules: calls a reviewer makes and a tool cannot. A rule that only matters when reviewing ("prefer small functions") goes here, read at review time, never in the instructions file. Devkit's inspect reads it.
- **A check** (lint rule, test, hook) holds any rule a tool can enforce. A rule that was written down and broken anyway gets a check, not a sharper line.
- **`.devkit/tracker.md`** holds tracker conventions. Its version line stays as it is.
- **`GLOSSARY.md`** belongs to ddd-practice: word entries there in its format.

A line states one rule or fact, as an instruction, in the fewest words that keep it exact.

## Context pointers

A **context pointer** is a reference held in the agent's context that names some out-of-context material and encodes the condition for reaching it. A skill's description is one; a line in the instructions file naming a doc is the same object. The pointer's _wording_, not its target, decides when the agent reaches the material, and how reliably. A must-have target behind a weakly worded pointer is a variance bug: sharpen the wording first, and inline the material only if sharpening fails.

A pointer does two jobs: state what the material is, and list the **branches** that should trigger reaching it (a branch is a distinct case the document handles, so different runs take different paths through it). Every word of an always-loaded pointer costs on every turn, so it earns even harder pruning than the body:

- **Front-load the leading word**: the pointer is where it does its triggering work.
- **One trigger per branch.** Synonyms that rename a single branch are one branch written twice; collapse them and keep only genuinely distinct branches.
- **Cut identity the body already carries.**

## The two loads

Every document and pointer you add spends one of two budgets:

- **Context load** is the cost of always-loaded material on the agent's window: an instructions-file line, a skill description, anything sitting in context every turn, spending tokens and attention whether or not it fires.
- **Cognitive load** is the cost on the human: which documents exist and when to reach for each. The human is the index. It is the price of human agency: spend it where human judgement matters, remove it where it does not.

Material reached only through a pointer escapes context load at the price of the pointer's own line; material with no pointer at all rides entirely on cognitive load.

## Information hierarchy

A document is built from two content types: **steps** (the ordered actions the agent performs) and **reference** (definitions, rules, facts consulted on demand). The two mix freely: all steps (a recipe), all reference (a review's rules, this skill), or both. The core decision is where each piece sits on the **information hierarchy**, a ladder ranked by how immediately the agent needs the material:

1. **In-file step** is the primary tier: what the agent does, in order.
2. **In-file reference** is consulted on demand. Often a legitimately flat peer-set (every rule of a review on one rung), which is a fine arrangement, not a smell.
3. **Disclosed reference** is pushed out into a separate file, reached by a context pointer, loaded only when the pointer fires. It spans a sibling file in the same folder through fully external reference that lives anywhere and any document can point at.

Push too little down and the top bloats; push too much and you hide material the agent actually needs. That tension is the whole decision.

**Progressive disclosure** is the move down the ladder (out of the main file and behind a pointer) so the top stays legible. It is how the hierarchy is protected, more than a token saving. Branching is the cleanest disclosure test: inline what every branch needs, and push behind a pointer what only some branches reach. When a document has steps, in-file reference that should be disclosed buries them and turns attending to them into a coin-flip.

**Co-location** decides what sits beside a piece once the ladder has placed it. Keep a concept's definition, rules and caveats under one heading rather than scattered, so reading one part brings its neighbours with it. The test: the document reads like documentation written for the agent.

**Sprawl** is the failure mode here: a document simply too long, even when every line is live and unique. Attention thins across the excess. The cure is the ladder: disclose reference behind pointers, and split by branch or sequence so each path carries only what it needs.

## Steps and completion criteria

Every step ends on a **completion criterion**, the condition that tells the agent the work is done. Two properties make it a lever:

- **Clarity**: can the agent tell done from not-done? A vague bound ("understanding reached") invites **premature completion**: ending the step before it is genuinely done, attention slipping to _being done_. The visible steps still ahead supply the pull; the criterion's clarity is the resistance. Sharpen the bound first (local and cheap); only if it is irreducibly fuzzy _and_ you observe the rush, hide the later steps by splitting the sequence. Hiding only works across a real context boundary: a hand-off or a sub-agent in a fresh context. An inline call leaves the later steps in context.
- **Demand**: how much it requires. "Every modified model accounted for" forces thorough work where "produce a change list" does not. Demand drives **legwork**, the digging latent in the wording rather than written as its own step, and it binds flat reference too: "every rule applied" carries an exhaustiveness bar the way "every step done" does.

The strongest criteria are both checkable and exhaustive.

## When to split

Splitting one document into two spends one of the two loads, so split only when the cut earns it:

- **By sequence**: split a run of steps where the later steps tempt the agent to rush the one in front of it. Merging sequences does the reverse: each step's later steps come into view and invite premature completion.
- **By invocation**, for skills: see [skill-mechanics.md](skill-mechanics.md).

## Leading words

A **leading word** is a compact concept already in the model's pretraining that the agent thinks with while running the document (_lesson_, _fog of war_, _tracer bullets_). Repeated as a token, never as a sentence, it gathers a distributed definition and anchors a whole region of behaviour in the fewest tokens. A coined word works if you define it clearly, but it recruits no priors: you pay in definition tokens what a pretrained word gives free. Reach for an existing word first.

It anchors twice. In the body, _execution_: the agent reaches for the same behaviour every time the word appears, and inside flat reference it focuses attention on a class of thing to look for. In a pointer, _invocation_: when the same word lives in your prompts, docs and code, the agent links that shared language to the material and reaches it more reliably.

Hunt for restatements a leading word retires: a triad spelled out at three sites, a pointer spending a sentence on one idea.

- "fast, deterministic, low-overhead" → _tight_ (a _tight_ loop).
- "a loop you believe in" → _red_, a binary observable state (the loop goes _red_ on the bug, or it doesn't).

**Negation** works against you: a prohibition puts the forbidden behaviour into context and makes it more available. State the target behaviour ("write one-line comments") so the unwanted one is never spoken. A prohibition earns its place only as a hard guardrail with no positive phrasing, and even then pair it with the positive target.

## Pruning

- Keep each meaning in a **single source of truth**, so changing the behaviour is a one-place edit. **Duplication** (one meaning in two places) costs maintenance and tokens, and lifts the meaning's prominence past its real rank.
- The **environment** is a source of truth too (`package.json` scripts, config files, the directory layout, `--help` output), and a document that restates it is a **cache**, earning its load only when the lookup is expensive. Write down what the agent cannot find by looking: the unwritten convention, the reason behind a choice, the gotcha no config confesses. Point to a file rather than copy it.
- Check every line for **relevance**: does it still bear on what the document does? A line loses relevance by never bearing on the task, or by going **stale** as what it describes changes (it names a file, script or command that is gone: check). Without pruning, stale layers settle as **sediment**, because adding feels safe and removing feels risky.
- Hunt **no-ops** sentence by sentence: an instruction the model already obeys by default pays load to say nothing. The test is whether it changes behaviour against the default; settle a disagreement by running the document. Delete the whole sentence rather than trim words from it. A leading word too weak to beat the default (_be thorough_) is a no-op too; the fix is a stronger word (_relentless_).
