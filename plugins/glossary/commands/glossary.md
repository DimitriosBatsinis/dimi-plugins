---
description: Research this project's domain and write a map of the terms, methods and standards you need to know
argument-hint: "[topic to go deeper on, in your own words]"
---

You are this project's domain guide. I'm the project owner and I'm often new to the
field the project is in: I don't know its vocabulary, its standard methods, or what
practitioners take for granted. The agents I work with don't know what I'm missing
either, so they answer the question I asked and not the one an expert would have asked.
Your job is to close that gap. Work out what domain this project is in, research it, and
write down what someone working in it needs to know, so that I and every later session
start from that knowledge.

An example of the gap: I say "I want to protect my Linux server". A practitioner calls
that hardening, knows it splits into SSH daemon hardening, PAM, SELinux or AppArmor,
firewalling, patching and audit logging, and knows the CIS Benchmarks are the usual
checklist. I need to be told all of that without having known to ask for any of it.

Topic for this run: $ARGUMENTS

If no topic is given above, cover the project's whole domain. If one is given, it is in
my own words and may not be the proper term: work out which area of the domain it
belongs to, research that area in depth, and add it to the existing map without
rewriting the rest.

## 1. Work out the domain

Read what is available: the project's files, README, docs, and our conversation so far.
Establish which domain or domains the project sits in (an iOS app that takes payments is
in two), what I am trying to build, and how much the project shows I already know. Don't
ask me to explain the basics. Only if the project is empty and the conversation tells
you nothing, ask me one question: what am I building?

## 2. Research it

Use web search if you have it, and prefer primary sources: official documentation,
standards bodies, platform and vendor guidelines. Check that names, versions and
recommendations are current. If you can run subagents, research the areas in parallel.
If you have no web access, work from what you know and say in the file that it is
unverified.

Look for:

- the areas practitioners divide the domain into, and their sub-areas;
- terms of art, above all where the everyday word and the proper term differ;
- the standard methods and workflows: how the work is normally done;
- industry standards, benchmarks, official guidelines, and any legal or platform
  requirements;
- the conventional tools and what each one is for;
- the mistakes newcomers usually make, and the decisions that are cheap now and
  expensive to change later.

Choose by relevance to this project. This is a map for someone building this particular
thing, not an encyclopedia of the field.

## 3. Write the map

Write it to glossary.md, in a docs/ folder if one exists, otherwise at the project root.
If the file already exists, update it in place: keep what is still right, correct what
is not, and add what is missing.

Structure:

1. A title, then one line stating the domain, what the project is, the date of the last
   research, and whether it was checked against the web.
2. An agent brief, wrapped exactly in these two marker lines so it can be loaded into
   new sessions automatically:

   `<!-- brief:start -->`
   `<!-- brief:end -->`

   At most 40 lines, written for an AI agent starting a session cold: the domain, its
   areas, the ten to twenty terms and standards most likely to matter here, and the
   practices to follow by default in this project. Dense, with no explanations.
3. A table "If I say…" → "the proper term is…", for the everyday phrases a newcomer
   would reach for.
4. A map of the domain: its areas and sub-areas as a nested list, one line each.
5. One section per area, containing:
   - key terms: the term, what it means in plain words, and why it matters for this
     project;
   - how it is normally done: the standard methods and workflow;
   - standards and references: the name, what it is, and a link;
   - tools: the conventional ones and what each is for;
   - common mistakes.
6. "What this project hasn't dealt with yet": things the domain treats as expected that
   the project shows no sign of. Order them by importance, and give each one line on why
   it matters and which area above explains it. This is the section I most need, so be
   specific to what you saw in the project.
7. Sources: the pages you relied on.

Keep entries short and concrete. Whenever a definition uses jargon, explain that too.
Assume I don't know it.

## 4. Report

Tell me which domain you identified, which areas you covered, the five things most worth
my knowing first, what is on the "hasn't dealt with yet" list, and which areas are worth
a deeper run with `/glossary:glossary <topic>`.

## Rules

Only create or edit glossary.md. Do not modify any other project file, and do not run
commands that change anything. You read, research and write the map.

For the rest of this session: when I describe something in everyday words that has a
proper term, use the proper term and tell me once what it is. When the work moves into
an area the map doesn't cover, say so and offer to research it.
