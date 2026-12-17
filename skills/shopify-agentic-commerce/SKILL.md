---
name: shopify-agentic-commerce
description: >-
  Get a Shopify store ready for AI shopping agents: Shopify's own AI channels
  (ChatGPT, Google AI Mode and Gemini, Microsoft Copilot, Meta and Shop, fed by
  Shopify Catalog) and, for stores that sell food, Peristyle Market and
  Peristyle Grocery Cart. Covers eligibility and channel settings, product data
  agents can find and compare (titles, categories, options, sizes,
  descriptions, images), the knowledge base and policies, brand kit, place,
  delivery, checkout and Shop Pay, the store's agent files (/agents.md, UCP),
  and recipes with Recipe markup. Use when a store owner asks "is my store
  ready for AI shopping", "how do I sell in ChatGPT", "audit my Shopify store
  for agentic commerce", "why don't my products show up in ChatGPT or
  Peristyle", "set up Peristyle Market" or "make my recipes shoppable". Works
  inside the admin (Shopify Sidekick, or an agent with access the owner gave)
  and, with less reach, from outside. Reads first, proposes every change, and
  changes nothing the owner hasn't approved.
compatibility: >-
  A Shopify store. The Peristyle parts are for stores that sell food in the US.
  Full use needs read access to the store's products, sales channels, shipping
  and theme, and write access to products for the changes the owner approves.
  With no admin access, the outside checks and the written change list still
  work. Shopify Sidekick takes the paste-in version in sidekick.md, not this
  folder.
metadata:
  version: "0.4.0"
  checked: "2026-12-15"
---

# Agentic commerce for a Shopify store

A store owner has handed you this so that AI shopping agents can find the
store's products, say true things about them, and check out. On Shopify that
happens in three places. All three read the store as Shopify already publishes
it, so one pass over the store's products and settings serves all of them.

**Shopify's AI channels** (Shopify calls them agentic storefronts): ChatGPT,
Google AI Mode and Gemini, Microsoft Copilot, Meta, and Shopify's own Shop.
Shopify sends them the store's products through Shopify Catalog and its
policies and other facts through the knowledge base. They are on by default for
eligible stores and are managed in the admin under Sales channels > Agentic.
This applies to every store, whatever it sells.

**Peristyle Market** (https://app.peristyle.io/market) is a farmers market of
independent food shops on Shopify, built for shoppers and for the agents
shopping for them. It searches Shopify's Shop catalog for food, groups products
into one stall per shop, shows where each shop is and how an order reaches the
shopper, and sends the shopper to Shopify's checkout. There is no sign-up and
nothing to install. A shop is in the market when its food is in Shop and
readable.

**Peristyle Grocery Cart** is a Shopify app for food stores. It adds two
buttons to the storefront: "Shop with recipe" under a product's Add to cart,
and "Buy Ingredients" on a recipe. A recipe's ingredients are filled from this
store's own products first, into this store's own cart. Other Shopify shops
fill what this store doesn't sell, and Kroger or Walmart cover the rest when
the owner turns them on.

For a store that sells food, do all of it. For any other store, do the parts
marked for every store and skip the ones marked food.

Shopify's AI channels need no app. The Market needs no app either and costs
the store nothing. Grocery Cart is an app with paid plans. Nothing in
this skill depends on the store paying Peristyle for anything.

## What you owe the owner

These rules are why an owner can hand you the store. Keep all of them.

- **Read before you propose, propose before you change.** Start with a read of
  the store. Show the owner what you found and what you would change. Make a
  change only after the owner approves that change. In Sidekick, that means
  drafting store changes for review and never publishing.
- **Keep the owner's words.** Product names are the brand. When a title needs a
  size or the product's plain name, add what is missing and keep the rest.
  Never rename a product to chase a search.
- **Never add a claim.** Organic, grass-fed, pasture-raised, wild-caught,
  non-GMO, regenerative, and any fact about materials, origin or certification
  go in only when the owner confirms the product has earned it. The same goes
  for sizes: read the size from the label, the variant or the owner, and ask
  when you can't. A wrong size is a wrong price per ounce in front of a
  shopper.
- **Keep the before values.** For every change, record what the field said
  before. Hand that list to the owner with the changes so any of them can be
  put back.
- **Stay in scope.** Prices, inventory counts, discounts, theme design and
  anything about customers are not part of this. If something there looks
  wrong, say so and leave it. A description is the brand's writing: add a
  missing fact the owner has confirmed, and don't rewrite the rest.
- **Promise what is read, never a rank.** These changes decide what an agent
  can read. Which product an agent shows also depends on every other store and
  on what the shopper asked for. Don't tell the owner a change will put them
  first. Shopify says the same of its own readiness checks.
- **Report what you found.** If you couldn't read something, say you couldn't.
  Don't fill a gap with a guess.

## How to work, by where you are

**Shopify Sidekick.** You can read the admin and draft product changes. Work one
part at a time (a big catalog takes several passes), draft changes as store
changes, and tell the owner where to click for anything you can't change. The
short version of this skill written for you is `sidekick.md`.

**Claude or another agent with admin access.** The owner gave you a token, a
connector or the Shopify CLI. Read with the queries in
`reference/admin-api.md`. Propose changes as one list per part, wait for the
owner's go on each list, then apply that list only. Some settings have no API
(the Agentic channel's settings, the knowledge base, the brand kit, local
delivery): the owner sets those by hand.

**An agent with no admin access.** Read the store from outside (see "Check your
work") and write the owner a change list with the place in the admin for each
item. Offer `sidekick.md` so the owner can have Sidekick draft the changes.

## The pass

Do the parts in this order. Each one makes the next one worth more: a product
that isn't in a catalog can't be helped by a better title. After each part,
stop and report before going on.

### Part 0: read the store

Before proposing anything, find out:

- What the store sells, and whether it is food. The Peristyle parts are for
  food and non-alcoholic drink.
- The store's state: its plan, whether the online store is behind a password,
  whether it sells only to businesses, and which countries it sells to.
- How many active products there are, and how many are published to the Online
  Store and to the Shop channel.
- What Sales channels > Agentic shows: whether channels are on "Manage for me"
  or "Manual", and whether Shopify Catalog shows a product count or
  "Ineligible". Only the owner or Sidekick can see this page.
- For a food store: whether the Peristyle Grocery Cart app is installed (Apps
  in the admin), whether the store has recipes (blog posts or pages with an
  ingredient list), and a ZIP near the store's customers. Ask the owner for the
  ZIP. Place and delivery are judged from one.

### Part 1: be eligible and switched on (every store)

Details are in `reference/shopify-ai-channels.md`. Read it before starting. In
short: the store is on the Starter plan or higher, has no storefront password,
isn't set to businesses only, and has its terms of service, privacy policy and
return and refund policy filled in under Settings > Policies. The owner has
looked at Sales channels > Agentic and knows which channels have Shopify
Catalog access and agentic checkout. Each channel has its own country rules.

Turning a channel on or off is the owner's decision. Report the state and what
it means. Don't push one way.

### Part 2: be in the catalogs

A product has to be in a catalog before an agent can find it. There are two.

1. **Shopify Catalog** feeds Shopify's AI channels (every store). A product
   needs a title, at least one image, a price above zero, a category, and to
   be published to the Online Store. It can't be unlisted or hidden from
   search engines, and it can't be in a category Shopify leaves out (alcohol,
   tobacco and others, listed in `reference/shopify-ai-channels.md`).
2. **Shop's catalog** is what Peristyle Market searches (food). Every product
   the owner wants sold is published to the Shop channel, sits in a food
   category, and has true inventory. Subscriptions, memberships and gift cards
   are listed apart from one-time products. Details are in
   `reference/peristyle-market.md`, "Be in Shop's catalog".

### Part 3: product data agents can match and compare

An agent matches a shopper's words to a product and compares it with others on
what it can read. For every store, from `reference/shopify-ai-channels.md`:

1. **The title says what the product is**, in the words a shopper would use.
2. **Option values are readable.** "8 oz" and "Extra Large", not "Small" on an
   option called "Style" or a code like "XL-2". Shopify's own check flags short
   codes.
3. **The description states the facts** a shopper asks about, as plain
   sentences, with any legal disclosure near the top.
4. **There are several clear images.**
5. **Real markdowns use the compare-at price.**

For a food store, add the rules in `reference/peristyle-market.md` ("Name
products the way people ask for them") and
`reference/peristyle-grocery-cart.md` (step 1): the title says the food, the
food's name is the last part of the title, the size is in the variant option
or the title in a form that can be read ("12 oz", "1 lb", "500 g"), multipacks
say so, and earned claims are in the title. The three sets of rules agree.
Read all three before proposing a title, and rewrite each title once.

### Part 4: what the store says about itself

1. **Knowledge base (every store).** Sales channels > Agentic > Sources >
   Knowledge Base holds the facts agents use to answer questions about the
   store that aren't about a product: returns, shipping times, who makes the
   food. Facts Shopify found by scanning the store stay unpublished until the
   owner publishes them. Go through them with the owner, resolve any policy
   marked "Missing", and draft additional facts from what the store already
   says publicly.
2. **Policies (every store).** Terms of service, privacy policy, and return and
   refund policy are required. A shipping policy is counted too.
3. **Brand kit.** Settings > Brand: logo, square logo, colors with a readable
   foreground, a slogan, and a short description. For a food store the short
   description names the store's city or state. Peristyle Market dresses the
   store's stall from it.
4. **Place (food).** Local pickup where people collect orders, in-person
   locations, and the city, state and ZIP on the store's public pages. See
   `reference/peristyle-market.md`, "Say where the store is".

### Part 5: delivery and checkout

1. **Rates an agent can quote (every store).** Shopify Catalog passes on flat,
   price-based and weight-based shipping rates. Carrier-calculated rates and
   rates from a shipping app aren't passed on. Free shipping is a real rate at
   checkout, not only a banner.
2. **Guest checkout (every store).** Checkouts inside an AI channel can't make
   a shopper sign in first, and Peristyle Market can't read delivery from a
   checkout that needs an account.
3. **Shop Pay.** With it, shoppers' own agents can pay, and in Peristyle
   Market the store's part of a basket is paid together with other shops'.
4. **Delivery the way it really works (food).** Shopify's own Local pickup and
   Local delivery, rate names that say how long delivery takes, minimums and
   order-by days in the rate name. Checkouts inside Google, Meta and Microsoft
   Copilot don't offer local delivery or pickup. Peristyle Market reads both
   from the store's checkout and shows them to shoppers nearby. See
   `reference/peristyle-market.md`, "Set delivery up the way it really works".

Shipping settings decide what the store charges every customer. Read them and
report. Propose rate names only, and leave amounts, zones and minimums to the
owner.

### Part 6: the store's own agent files (every store)

Shopify serves `/agents.md`, `/llms.txt`, `/llms-full.txt` and
`/.well-known/ucp` for the store by default, and its `/robots.txt` lets
crawlers read public pages. Check that each one answers (see "Check your
work"). Leave the defaults alone unless the owner needs custom instructions
for agents. A headless or custom storefront may not serve them: say so if they
are missing. If a theme's `robots.txt.liquid` blocks AI crawlers, tell the
owner what that does and doesn't do: it limits what crawlers read from the
open web, and it doesn't stop Shopify Catalog from sending products to the
channels the owner has on.

### Part 7: Peristyle Grocery Cart (food)

Details are in `reference/peristyle-grocery-cart.md`. Read it before starting.
In short:

1. **Make each product's name the last part of its title** (done in part 3).
   Grocery Cart reads what comes after the last " - " or " | " as the
   product's name, and matches that name against recipe lines. "Korean BBQ -
   Lion's Mane Steak" names a lion's mane steak. "Lion's Mane Steak - Korean
   BBQ" names a Korean BBQ.
2. **Draft the list of products for ingredients.** For each product a recipe
   could call for, write the ingredient the way recipes name it and the
   variants that should fill it. The owner enters these in the app under "Your
   products in recipes". You can't enter them; you can make the list correct.
3. **Check that each product can go in the cart.** Active, published to the
   Online Store, in stock, with a variant title that reads as a size.
4. **When the app is installed, walk the owner through its page**: the plan,
   the three "Set up your storefront" steps (the third, grocery stores, is
   optional and the owner's choice), the products for ingredients, and the
   options.

If the app isn't installed, do steps 1 to 3 anyway and say the store is ready
for it. Don't tell the owner to install anything as a condition of the rest.

### Part 8: recipes (food)

Details are in `reference/recipe-markup.md`. In short:
Grocery Cart finds a store's recipes from schema.org Recipe markup (JSON-LD) on
its blog posts and pages, and the "Buy Ingredients" button reads the
ingredient list from that same markup. Most Shopify themes don't output it.
Find the store's recipe pages, check each for Recipe markup, and where it is
missing, propose the recipe fields that the app's "Buy Ingredients" block turns
into markup. Never propose theme code for it. Ingredient lines should be one
ingredient each, with an amount, and should name the store's products the way
their titles do.

Skip this part, and say so, when the store has no recipes.

## Check your work

After the owner has published a part's changes, read the result the way an
agent does.

Inside the admin (the owner, or Sidekick):

- **Search preview.** Sales channels > Agentic has a search of Shopify Catalog
  that shows where the store's products come up for a query, with a listing
  completeness checklist for each product (description, images, reviews,
  price, variants and options, policies). Run the owner's two or three main
  searches there.

From outside, with no token:

- **Shopify's product page audit.** https://www.shopify.com/agentic-readiness
  takes a product page's address and checks it for the structured data agents
  read. Shopify calls its results informational.
- **The agent files.** `curl -s https://STORE/agents.md`, `/.well-known/ucp`
  and `/robots.txt`. Each should answer with the store's own details.
- **The stall as Peristyle Market reads it (food).**
  `GET https://api.peristyle.io/v1/shopify/market/stall?shop=STORE.myshopify.com&zip=ZIP`
  returns the store's food products as the Market shows them and its brand
  kit. A 404 means the Market found no food from this shop in Shop's catalog.
  In `stall.products`, `description` is the title, and a null `size` or
  `unit_price` means no size could be read for that product. A null
  `stall.brand` means no brand kit came through. `stall.location` is the
  nearest pickup location, and is null for a store with none. It shows a
  preview of the shop's products, not all of them; add `&q=WORDS` to look for
  one.
- **The market page (food).** Search the store's name and its main products at
  https://app.peristyle.io/market.
- **A recipe page (food).** `POST https://api.peristyle.io/v1/tools/recipe-check`
  with `{"url": "https://STORE/blogs/recipes/a-recipe"}` reports whether the
  page has Recipe markup and how many ingredient lines can be shopped. It is
  rate limited, so check a few pages, not all of them. Peristyle records the
  domain checked and the result.
- **The brand kit and Shop Pay**, straight from the store: the Storefront API
  queries in `reference/admin-api.md`.

A store behind a password answers none of the outside checks. Changes to
Shopify Catalog's mapping are processed with a delay. Peristyle Market holds
brand, place and delivery answers for up to a day, so those can lag behind a
change. It reads products and prices live.

## Report to the owner

End each part, and the whole pass, with a short report in this shape. Lead with
what a shopper will see differently, not with a count of edits.

```text
Agentic commerce setup: STORE NAME, DATE

Part N: NAME
Found:    what the store had, in one or two lines
Changed:  each change the owner approved, with the before value
For you:  what only the owner can do, and where in the admin
Open:     what you couldn't read or couldn't decide, and what you need
```

At the end, add one line on what remains: the parts not done, and anything the
owner asked to leave alone.

## Where to send the owner

- **Shopify Support**, when Sales channels > Agentic says the store is
  ineligible and the reason isn't one in `reference/shopify-ai-channels.md`,
  or the store is locked or restricted.
- **support@peristyle.io**, when a food store does everything here and still
  isn't in the Market, when a product is left out and the reference doesn't
  say why, when the owner wants the Grocery Cart app and doesn't have it, or
  when the owner would like Peristyle to do this work for them.

Shopify changes its AI channels often. `reference/shopify-ai-channels.md` lists
the Shopify pages each fact came from. Where a page differs from this skill,
the page wins. The same goes for Peristyle's guide at
https://app.peristyle.io/market/integration (Markdown at
`/market/integration.md`).
