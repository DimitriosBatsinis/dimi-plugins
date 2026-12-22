# dimi-plugins

A personal [Claude Code](https://code.claude.com) plugin marketplace.

## Plugins

### `glossary`

Researches the domain your project is in and writes a `glossary.md` with what you need to
know to work in it: the vocabulary, the sub-areas, the standard methods, the industry
standards and the usual mistakes, plus a list of what the project hasn't dealt with yet.
A session-start hook then loads a brief from that file into every new session of the
project, so the agent starts with the domain knowledge too. See the
[plugin README](plugins/glossary/README.md).

## Install

On any machine with the `claude` CLI:

```bash
claude plugin marketplace add DimitriosBatsinis/glossary-marketplace
claude plugin install glossary@dimi-plugins
```

Then, in any project, invoke it with `/glossary:glossary`, or with
`/glossary:glossary <topic>` to go deeper on one area.

### Update later

```bash
claude plugin marketplace update dimi-plugins
claude plugin update glossary@dimi-plugins
```

### Cloud sessions

Plugins installed locally do **not** carry into Anthropic-hosted cloud sessions. To use
it there, add the marketplace/plugin in your account at
<https://claude.ai/customize/plugins>, then start a new session.
