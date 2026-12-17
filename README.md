# Shopify Agentic Commerce

An agent skill that gets a Shopify store ready for AI shopping agents. A store
owner hands it to their own assistant (Claude, Shopify Sidekick, or any
[Agent Skills](https://agentskills.io) host). The assistant reads the store,
says what agents can and can't read, and proposes each fix with the current
value beside it. It changes nothing the owner hasn't approved.

It covers three places a Shopify store meets a shopping agent:

| Place | For | What it reads |
| --- | --- | --- |
| **Shopify's AI channels**: ChatGPT, Google AI Mode and Gemini, Microsoft Copilot, Meta, Shop | Every store | Shopify Catalog, the knowledge base, the store's checkout |
| **[Peristyle Market](https://app.peristyle.io/market)**: a farmers market of independent food shops on Shopify | Stores that sell food | Shop's catalog, the brand kit, locations, the store's checkout |
| **Peristyle Grocery Cart**: a Shopify app that turns a recipe into a cart, the store's own products first | Food stores with recipes | Product titles, the owner's picks, Recipe markup |

A store that sells something other than food gets the first row. A food store
gets all three in one pass, because the same titles, sizes and settings serve
each.

## What it checks

1. **Eligible and switched on.** Plan, storefront password, policies, and what
   Sales channels > Agentic shows for each channel.
2. **In the catalogs.** What a product needs to be in Shopify Catalog and in
   Shop's catalog, and what each one leaves out.
3. **Product data agents can match and compare.** Titles, categories, option
   values, sizes, descriptions, images. For food: sizes that give a price per
   ounce, multipacks, and names a recipe line can match.
4. **What the store says about itself.** The knowledge base, policies, the
   brand kit, and where the store is.
5. **Delivery and checkout.** The rates agents can quote, guest checkout, Shop
   Pay, and what checkouts inside each channel don't support.
6. **The store's agent files.** `/agents.md`, `/llms.txt`, `/.well-known/ucp`
   and `robots.txt`.
7. **Recipes.** The products that fill recipe ingredients, and schema.org
   Recipe markup on recipe pages.

## Install

**Any Agent Skills host** (Claude Code, Cursor, Codex and others):

```sh
npx skills add peristyle-io/shopify-agentic-commerce
```

**Claude Code, as a plugin:**

```text
/plugin marketplace add peristyle-io/shopify-agentic-commerce
/plugin install shopify-agentic-commerce@peristyle-shopify-skills
```

**Claude (claude.ai and the desktop app):** download the ZIP from the latest
[release](https://github.com/peristyle-io/shopify-agentic-commerce/releases)
and upload it where Claude's settings list skills.

**Shopify Sidekick:** Sidekick takes no file. Open
[`sidekick.md`](skills/shopify-agentic-commerce/sidekick.md), copy the paste,
and send it to Sidekick in your admin. Ask Sidekick to save it as a skill to
run it again later.

Then ask: "Is my store ready for AI shopping?" or "Set my store up for
Peristyle Market."

## How it treats a store

- It reads before it proposes, and proposes before it changes.
- It keeps the owner's product names and adds only what is missing.
- It never adds a claim or a size the owner hasn't confirmed.
- It records the before value of every change.
- It leaves prices, inventory, discounts and theme design alone.
- It promises what an agent can read, never a rank.

To read beyond the store's public pages, the assistant needs access the owner
gives it: Sidekick already has it, and another agent needs an Admin API token
or a connector. With no access it still runs the outside checks and writes a
change list.

## What it calls

Everything is read-only and needs no key.

| Call | For |
| --- | --- |
| The store's own `/agents.md`, `/.well-known/ucp`, `/robots.txt` and Storefront API | The agent files, the brand kit, locations, Shop Pay |
| `GET api.peristyle.io/v1/shopify/market/stall` | The store's stall as Peristyle Market reads it |
| `POST api.peristyle.io/v1/tools/recipe-check` | Whether a recipe page has Recipe markup. Peristyle records the domain checked and the result |

## Layout

| Path | What |
| --- | --- |
| `skills/shopify-agentic-commerce/SKILL.md` | The rules, the parts in order, the checks, the report |
| `reference/shopify-ai-channels.md` | Shopify's AI channels: eligibility, Shopify Catalog, the knowledge base, checkout, agent files, with links to Shopify's pages |
| `reference/peristyle-market.md` | What Peristyle Market reads and how to set it |
| `reference/peristyle-grocery-cart.md` | How a recipe line finds a store's product, and the app's page |
| `reference/recipe-markup.md` | Recipe JSON-LD: what is read, the fields the app turns into markup, the recipe check |
| `reference/admin-api.md` | Read-only queries, and how to apply approved changes |
| `sidekick.md` | The whole setup as one paste for Shopify Sidekick |

`sh scripts/package-skill.sh` builds the ZIP into `dist/`.

## Keeping it true

The Shopify facts were read from Shopify's help and developer pages on
2026-12-09, and `reference/shopify-ai-channels.md` links each page. Shopify
changes these channels often: where a page differs from the skill, the page
wins. The Peristyle facts describe what the Market and Grocery Cart do today,
and the live guide is at https://app.peristyle.io/market/integration.

Found something out of date? Open an issue.

## License

[MIT](LICENSE)
