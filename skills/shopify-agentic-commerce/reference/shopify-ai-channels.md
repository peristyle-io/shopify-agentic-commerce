# Shopify's AI channels: what is read, and how to set it

For every store. Shopify calls these channels agentic storefronts. Each
section says what to check, where it is set, and what Shopify does with it.
Everything here was read from Shopify's own pages on 2026-12-09; they are
listed at the end. Shopify changes these channels often. Where one of its
pages differs from this file, the page wins.

## Contents

- What they are, and where they are managed
- The store has to be eligible
- Each channel has its own rules
- A product has to be in Shopify Catalog
- What Shopify's own check counts
- What Shopify Catalog sends
- Catalog mapping
- The knowledge base
- Checkout, channel by channel
- The store's agent files, and robots.txt
- Seeing how it is going
- Turning a channel off
- What you can change, and what only the owner can
- Shopify's pages

## What they are, and where they are managed

Shoppers find and buy a store's products inside AI channels: ChatGPT, Google AI
Mode and Gemini, Microsoft Copilot and Meta. Shopify's own Shop is listed
beside them. Shopify sends the channels the store's product data through
Shopify Catalog. There is no app to install and no separate ChatGPT sales
channel.

They are on by default for an eligible store, and they are managed at **Sales
channels > Agentic** (https://admin.shopify.com/apps/agentic). The page isn't
under Settings > Sales channels.

| On the Agentic page | What it is |
| --- | --- |
| Channels | Each AI channel and its state. The default setting is "Manage for me". Switched to "Manual", each channel gets two toggles, "Shopify Catalog access" and "Agentic checkout", and there is an "Automatically enable new channels" setting. |
| Sources | Shopify Catalog, with a product count or an "Ineligible" warning, and the Knowledge Base. |
| Analytics | Sales, orders, online store sessions and conversions, by channel. |
| Search preview | A search of Shopify Catalog that shows where the store's products come up. |

Orders that come from an AI channel are marked with the channel in the admin.
Selling this way needs the owner's agreement to Shopify's Agentic Storefronts
Supplemental Terms of Service.

## The store has to be eligible

| Check | Where | Why |
| --- | --- | --- |
| The store is on the Starter plan or higher. | Settings > Plan | A store on a lower plan, or in development mode, isn't included. |
| The online store has no password. | Online Store > Preferences | A store behind a password is treated as private. |
| The store doesn't sell to businesses only. | Markets, customer accounts | Shopify detects a B2B-only store from its B2B catalogs, a customer account requirement or a storefront password. |
| Terms of service, privacy policy, and return and refund policy are filled in. | Settings > Policies | All four channels need all three. |
| The account is in good standing. | | Shopify looks at this over time: a verified email, two-step authentication, identity and business verification when asked, real sales, prompt fulfillment, few chargebacks, paid invoices. |

When the Agentic page shows the store as ineligible, it says why. A plan, a
password or a B2B-only setting is the owner's to change. A store that is
locked, restricted or opted out goes to Shopify Support.

## Each channel has its own rules

| Channel | Products come from | The store must sell to | Also |
| --- | --- | --- | --- |
| ChatGPT | Shopify Catalog | The United States | |
| Microsoft Copilot | Shopify Catalog | The United States | |
| Google AI Mode and Gemini | Google Merchant Center | The United States, Canada or Australia | A Google Merchant Center account linked on the Agentic page. Rolling out to eligible stores. |
| Meta | Shopify Catalog | At least one of Australia, Canada, Japan, Mexico, Singapore, the United Kingdom or the United States | Shoppable ads need the Facebook and Instagram channel with product syncing on. |

The store can be based anywhere. What counts is where it sells.

## A product has to be in Shopify Catalog

| Check | Where | Why |
| --- | --- | --- |
| A title and at least one image. | Products | A product without either is left out. |
| A price above zero. | Products > Pricing | Free products are left out. |
| Published to the Online Store (or the Hydrogen or Headless channel). | Each product's Publishing card | The product needs a page address an agent can send a shopper to. |
| Not unlisted, and not hidden from search engines. | Product status; the `seo.hidden` metafield | Both hide the product from agents as well. This is also how an owner keeps one product out on purpose. |
| A category. | Products > Category | Uncategorized products are left out. |
| Not in a category Shopify leaves out. | | See below. |

Categories Shopify Catalog leaves out: alcohol; tobacco and vaping; drugs and
smoking accessories; prescription and medical products; weapons, ammunition
and imitation weapons; explosives; laboratory products and hazardous
materials; adult content and sexual health products; money-related products;
add-ons such as warranties, installation and shipping insurance; finance and
insurance products; event tickets; live animals. A product can also be left
out for sensitive images or wording in its description.

Tell the owner which products are out and why. Don't move a product into a
category it doesn't belong in to get it listed.

## What Shopify's own check counts

The search preview on the Agentic page shows a listing completeness checklist
for each product. It is the closest thing to Shopify's own view of what makes
a listing strong.

| It counts | What it looks at | What to do |
| --- | --- | --- |
| Description | The number of words | Say what the product is, what it is made of, its size, who it is for and how it is used, as plain sentences. Facts only, and only ones the owner confirms. |
| Images | The number of images and other media | Several clear images. The owner supplies them. |
| Product reviews | The average rating and the count | Nothing an agent sets. Don't write or solicit reviews. |
| Pricing | Whether the price is within 15% of the lowest competing price | Report it. The price is the owner's. |
| Variants and options | For products with more than one option, short codes: up to three capitals, numbers or hyphens, such as "XL" on an option called "Style" | Spell option values out, and name the option for what it is ("Size", "Color", "Flavor"). |
| Shop policies | Refund, shipping, privacy policy and terms of service | Fill in the ones that are missing. |

Other guidance from the same pages:

- Keep titles, descriptions, images, categories, variants, options, prices and
  inventory current. Agents show what Shopify Catalog has.
- A legal disclosure a product needs goes in the first 6,000 characters of its
  description.

Changing an option value changes what shoppers see on the store's own product
page, in the cart and on new orders. Show the owner the before and after.

## What Shopify Catalog sends

The title, description, options, images, price, shipping prices and
availability.

Shipping prices are passed on for flat, price-based and weight-based rates
only. Carrier-calculated rates and rates from a shipping app aren't. Pickup,
local delivery and pickup points aren't either. Up to two options are sent for
each variant, the cheapest and the fastest, and they are estimates.

So for a store that wants agents to quote delivery:

| Check | Where | Why |
| --- | --- | --- |
| There is at least one flat, price-based or weight-based rate for the places the store sells to. | Settings > Shipping and delivery | A store with only carrier-calculated rates gives agents no shipping price to quote. |
| Products shipped by weight have a weight. | Products > Shipping | A weight-based rate needs one. |
| Free shipping over an amount is a rate. | Shipping rates | A banner on the site isn't read. |

Read these and report. Amounts and zones are the owner's.

## Catalog mapping

**Sales channels > Agentic > Sources > Shopify Catalog > Review product data
mapping.** For a store that keeps better data in metafields than in the
standard fields:

- **Product fields.** Choose what supplies the title and the description: the
  product's own field or a metafield, alone or combined with text. The page
  shows how many products each field covers, with a link to fix the ones that
  are empty. The category can't be mapped.
- **List price.** "Price" or "Compare-at price". The compare-at price is used
  only when it is higher than the current price.
- **Custom variant grouping.** For a store that lists each color or size as
  its own product: group them by a part of the title, a metafield or a tag, so
  agents see one product with options. Without it, the store's Combined
  Listings setup applies.

Changes here are processed with a delay. Only the owner can make them. Tell
the owner when the mapping would help, and what to choose.

## The knowledge base

**Sales channels > Agentic > Sources > Knowledge Base.** Shopify describes it
as the source of truth for agents for everything about the store that isn't a
product: how returns work, how long shipping takes, what the brand stands for.
When a shopper asks an agent about the store, the agent asks the knowledge
base.

| Check | Why |
| --- | --- |
| The facts Shopify found by scanning the store have been read, and the true ones published. | Scanned facts stay unpublished until the owner publishes them. Facts tied to the admin, such as policies and contact details, are published when Shopify creates them. |
| No policy is marked "Missing". | Company policies cover terms of service, privacy, shipping and returns. |
| Additional facts cover what shoppers ask that the store's pages don't answer. | An additional fact is a paragraph, a yes or no, or a set of tags. |

- The knowledge base holds 1,000 facts in all.
- Shopify doesn't change its content on the owner's behalf. It suggests
  updates, and the owner approves or rejects each one.
- A rescan of the store can take up to 48 hours.
- A custom storefront can add only additional facts.
- The older Shopify Knowledge Base app is retired on January 15, 2027. Stores
  with 1,000 facts or fewer are moved over. A store with more has to add the
  rest by hand before then.

Draft additional facts from what the store already says on its own pages, and
mark each one with where it came from. Useful ones for a food store: where the
food is made or grown, which days orders ship and how perishables are packed,
how allergens are handled, market days and pickup hours, and the minimum
order. The owner enters and publishes them.

## Checkout, channel by channel

| Channel | How a shopper pays |
| --- | --- |
| ChatGPT | Some purchases finish in the chat. The rest go to the store's own checkout in ChatGPT's in-app browser, or a new tab on the web. |
| Google AI Mode and Gemini | In the channel, once the Merchant Center account is linked. Otherwise the shopper is sent to the store. |
| Microsoft Copilot | In the chat, by card, for shoppers in the United States. |
| Meta | On Meta's surfaces where available, or the store's checkout in Meta's in-app browser. |
| A shopper's own agent | With Shop Pay. Nothing extra has to be switched on for it. |

Wherever the shopper pays, the order lands in the store's Shopify admin,
marked with the channel it came from.

Checkouts inside Google, Meta and Microsoft Copilot don't support:

- subscription-only products, bundles, customizable products and B2B-only
  products;
- local delivery, pickup in store and pickup points;
- a sign-in before checkout;
- Google Analytics and custom pixels (only the server-side started and
  completed events fire). Meta doesn't support checkout blocks.

A store that relies on any of these should hear it before the owner decides
which channels to keep on. A food shop that sells mostly by pickup and local
delivery is the usual case: see `peristyle-market.md`, which reads both.

On the Agentic plan (for a business whose storefront isn't a Shopify online
store), agentic checkout is off by default.

## The store's agent files, and robots.txt

Shopify serves these for every store by default.

| Address | What it is |
| --- | --- |
| `/agents.md` | The store's description for agents: its UCP and MCP endpoints, read-only addresses for browsing products, collections and search, the store's published policies, and guidance for shoppers' own agents. It leaves contact details out. |
| `/llms.txt`, `/llms-full.txt` | The same content as `/agents.md`, at the addresses some tools look for. |
| `/.well-known/ucp` | The store's Universal Commerce Protocol profile. UCP is an open standard for agents to shop on a buyer's behalf. |
| `/api/ucp/mcp` | The store's MCP endpoint for agents. |
| `/robots.txt` | Lets crawlers read the store's public pages: products, collections, pages, blogs and policies. |

- **Leave the defaults.** Shopify's advice is to use its managed `agents.md`
  unless the store needs custom instructions for agents. A custom one is a
  template named `agents.md.liquid` in the theme's `templates` folder (Online
  Store > Themes > Edit code). Only two Liquid objects work in it, `request`
  and `agents`; `shop`, `collections` and the rest render blank. That is the
  theme maintainer's work. Propose it and don't edit a live theme.
- **They are served at the store's primary domain**, with no language or
  market folder in front.
- **A headless or custom storefront may not serve them.** If `/agents.md` is a
  404, say so and name who maintains the storefront.
- **robots.txt is edited with a `robots.txt.liquid` template**, which Shopify
  Support doesn't help with. If the store's file blocks AI crawlers, the owner
  should know what that does: it limits what crawlers read from the open web,
  and crawlers aren't bound to obey it. It doesn't stop Shopify Catalog from
  sending products to the channels that are on. To keep products out of a
  channel, the owner turns off that channel's Shopify Catalog access.

## Seeing how it is going

On the Agentic page:

- **Analytics.** Sales, orders, online store sessions and online store
  conversions for the AI channels, for the last 30 days by default, with a
  report per channel.
- **Search preview.** "Search the Shopify Catalog to see how you might rank."
  It suggests recent searches where the store's products appeared, and shows
  the top ten and the store's closest matches for a query, with the listing
  completeness checklist.

Neither is available for a headless store. Use the search preview before and
after a round of changes, with the same queries, and give the owner both.
Don't call a move in the preview a result: other stores change too.

From outside, https://www.shopify.com/agentic-readiness checks one product
page for the structured data agents read. Shopify says its signals are
informational and don't guarantee a product will be shown.

## Turning a channel off

It is the owner's call, per channel, with the Agentic page set to "Manual".

- Turning off a channel's Shopify Catalog access can take up to 7 days to stop
  product data reaching it. Products can still be found by crawling the open
  web.
- For ChatGPT and Microsoft Copilot, that also turns off agentic checkout. For
  Google and Meta, agentic checkout stays on until it is turned off itself.
- It doesn't remove products from Shop.
- Channels with their own checkout (Google, Microsoft, Meta) receive the
  customer's name, email, phone and address for the orders placed there.
  Shopify doesn't share the store's customer list, its full order history or
  other channels' orders.

## What you can change, and what only the owner can

| Thing | An agent with product write access | Owner by hand |
| --- | --- | --- |
| Title, category, option names and values, compare-at price | Yes, after approval | Yes |
| Description | Draft the missing facts; apply after approval | Yes |
| Publishing to the Online Store | Yes, after approval | Yes |
| Images, prices, inventory counts | No: the owner's | Yes |
| Channels, Shopify Catalog access, agentic checkout, catalog mapping | No API here | Yes |
| Knowledge base facts | Draft them; the owner enters and publishes | Yes |
| Policies | Report what is missing. Don't write a legal policy | Yes |
| Plan, storefront password, B2B settings | Read only | Yes |
| `agents.md.liquid`, `robots.txt.liquid` | Propose, on a duplicate theme | Yes |

## Shopify's pages

- Agentic storefronts: https://help.shopify.com/en/manual/online-sales-channels/agentic-storefronts
- The Agentic page: https://help.shopify.com/en/manual/online-sales-channels/agentic-storefronts/agentic-home
- Products and data: https://help.shopify.com/en/manual/online-sales-channels/agentic-storefronts/products
- ChatGPT: https://help.shopify.com/en/manual/online-sales-channels/agentic-storefronts/chatgpt
- Google: https://help.shopify.com/en/manual/online-sales-channels/agentic-storefronts/google
- Meta: https://help.shopify.com/en/manual/online-sales-channels/agentic-storefronts/meta
- Microsoft Copilot: https://help.shopify.com/en/manual/online-sales-channels/agentic-storefronts/microsoft
- Knowledge base: https://help.shopify.com/en/manual/online-sales-channels/agentic-storefronts/knowledge-base
- Data and privacy: https://help.shopify.com/en/manual/online-sales-channels/agentic-storefronts/data-privacy
- Shopify Catalog requirements: https://help.shopify.com/en/manual/shopify-catalog/requirements
- Catalog mapping: https://help.shopify.com/en/manual/shopify-catalog/mapping
- robots.txt: https://help.shopify.com/en/manual/promoting-marketing/seo/editing-robots-txt
- agents.md: https://shopify.dev/docs/storefronts/themes/architecture/templates/agents-md-liquid
- Agentic commerce for developers: https://shopify.dev/docs/agents
- Sidekick skills: https://help.shopify.com/en/manual/ai-powered-tools/sidekick/skills
