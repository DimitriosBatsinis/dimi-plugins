# glossary

A Claude Code plugin that researches the domain your project is in and writes down what
you need to know to work in it: the vocabulary, the sub-areas, the standard methods, the
industry standards and the usual mistakes. It is for working in a field you are new to,
where neither you nor the agent knows what you are missing.

You say "protect my Linux server"; the map tells you this is called hardening, that it
splits into SSH daemon hardening, PAM, SELinux and more, and that the CIS Benchmarks are
the usual checklist.

## Use

Run `/glossary:glossary` in a project. It reads the project and the conversation, works
out the domain, researches it (on the web when it can), and writes `glossary.md` in
`docs/` if that folder exists, otherwise at the project root. The file holds:

- an agent brief: a compact summary for new sessions;
- a table from everyday phrases to the proper terms;
- a map of the domain's areas and sub-areas;
- a section per area with key terms, standard methods, standards and references, tools
  and common mistakes;
- a list of what the project hasn't dealt with yet;
- the sources it used.

Run `/glossary:glossary <topic>` to go deeper on one area, in your own words, for
example `/glossary:glossary keeping the server safe`. Running the command again updates
the existing file.

## In later sessions

A session-start hook looks for `glossary.md` in the project. When it finds one, it loads
the agent brief into the new session and tells the agent to use the proper terms, follow
the listed standards, and point out when work leaves the mapped areas. In projects
without a `glossary.md` the hook does nothing.

The hook is a bash script, so it needs bash on the machine (Linux, macOS, WSL or Git
Bash).

## Limits

The command is told to write only `glossary.md` and to change nothing else. That is an
instruction to the model, not an enforced restriction.
