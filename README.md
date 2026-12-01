# rails-conventions

Rails implementation and review skill. [Skill](SKILL.md) · [MIT license](LICENSE.txt)

## Install

With Node.js 22.20 or later, run this from your project directory and select your coding agent when prompted.

```bash
npx skills add https://github.com/ethos-link/rails-conventions --skill rails-conventions
```

Add `--global` to make the skill available across projects for your user account. To name an agent directly, pass `--agent` with its CLI identifier, such as `--agent codex`. See the [Skills CLI reference](https://github.com/vercel-labs/skills/blob/main/docs/commands.md) for all options.

Run `npx skills list` from your project to confirm the installation. For a global install, run `npx skills list --global`.

## Upgrade

Run the command that matches how you installed the skill. For a project install, run it from the same project directory.

```bash
# Project install
npx skills update --project rails-conventions

# Global install
npx skills update --global rails-conventions
```

## About EthosLink

EthosLink maintains this skill. The company builds software for small businesses and publishes open-source tools for developers. [About EthosLink](https://www.ethos-link.com/about)

- Reviato helps hotels, restaurants, and other local businesses collect private customer feedback and identify recurring themes in public reviews. [Visit Reviato](https://www.reviato.com/)
- Nuntio helps small businesses draft social posts, adapt them for each channel, and review and schedule them with their team. [Visit Nuntio](https://www.nuntiohq.com/)

## Validate changes

Run this from a checkout of this repository when editing the skill.

```bash
ruby scripts/validate_skill.rb
```

## References

- [Rails guides on main](https://github.com/rails/rails/tree/main/guides)
- [Hotwire](https://hotwired.dev/)
- [Agent Skills specification](https://agentskills.io)
- [Open Pstack debugging inspiration](https://github.com/ericlitman/open-pstack/tree/74da651/plugins/pstack/skills)
