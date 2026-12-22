# glossary

A Claude Code command that turns any project into one with a standing **glossary keeper
and plain-language translator**.

Run `/glossary:glossary` in a project and it reads whatever is there (files, README,
docs, and the conversation), infers the domain, and writes a `glossary.md` with a
plain-language → precise-term quick-reference plus grouped term entries. It also keeps a
`glossary-open-issues.md` noting any terms the project uses loosely or inconsistently.
After that first pass it stays available to translate your everyday phrasing into the
project's correct terminology on demand, adding new terms as they come up.

No setup or dependencies — it only reads the project and writes `glossary-*.md` files.
