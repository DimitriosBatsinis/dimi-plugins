# dimi-plugins

A personal [Claude Code](https://code.claude.com) plugin marketplace.

## Plugins

### `glossary`

Turns any project into one that has a standing **glossary keeper and plain-language
translator**. Run the command and it reads the project, writes a `glossary.md` (plus a
`glossary-open-issues.md` for terms used loosely or inconsistently), and from then on
translates your plain-language phrases into the project's correct terminology.

## Install

On any machine with the `claude` CLI:

```bash
claude plugin marketplace add DimitriosBatsinis/glossary-marketplace
claude plugin install glossary@dimi-plugins
```

Then, in any project, invoke it with `/glossary:glossary`.

### Update later

```bash
claude plugin marketplace update dimi-plugins
claude plugin update glossary@dimi-plugins
```

### Cloud sessions

Plugins installed locally do **not** carry into Anthropic-hosted cloud sessions. To use
it there, add the marketplace/plugin in your account at
<https://claude.ai/customize/plugins>, then start a new session.
