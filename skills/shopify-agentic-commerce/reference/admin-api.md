# Reading the store, and making approved changes

For an agent that works through the API. Sidekick doesn't need this file: it
reads the admin directly.

## Contents

- From outside: no token
- From inside: read-only Admin queries
- Changes, after the owner approves
- What has no API

## From outside: no token

The store's agent files, at its primary domain:

```sh
curl -s https://STORE/agents.md | head -60
curl -s https://STORE/.well-known/ucp
curl -s https://STORE/robots.txt
curl -sI https://STORE/ | grep -i '^location'
```

Passing: `/agents.md` and `/.well-known/ucp` answer with the store's own name
and addresses; `/robots.txt` doesn't turn away the crawlers the owner wants;
and the home page doesn't redirect to `/password`. A headless or custom
storefront may not serve the first two.

Every store also answers on its public Storefront API. Use the store's
`*.myshopify.com` domain.

The brand kit, exactly as the Market reads it:

```sh
curl -s https://STORE.myshopify.com/api/2025-10/graphql.json \
  -H 'Content-Type: application/json' \
  -d '{"query":"{ shop { brand { slogan shortDescription logo { image { url } } squareLogo { image { url } } colors { primary { background foreground } secondary { background foreground } } } } }"}'
```

Passing: an `https` logo and square logo, a primary color with both
`background` and `foreground` as hex, a slogan, and a `shortDescription` that
names the store's city or state.

Pickup locations and Shop Pay, in the same request shape:

```graphql
{ locations(first: 10) { nodes { name address { city provinceCode zip countryCode latitude longitude } } }
  shop { paymentSettings { supportedDigitalWallets } } }
```

Passing: at least one location with a city where people can collect orders (or
none, for a store that only ships: then the third row of "Say where the
store is" in `peristyle-market.md` places it), and
`SHOPIFY_PAY` in the wallets list.

The stall as the Market shows it:

```sh
curl -s 'https://api.peristyle.io/v1/shopify/market/stall?shop=STORE.myshopify.com&zip=ZIP'
```

In `stall.products`, `description` is the title; `size`, `unit_price` and
`unit_price_per` are null when no size could be read; `price_promo` is set when
a compare-at price makes it a sale. `stall.brand` is null with no brand kit.
`stall.location` is the nearest pickup location, null when there is none. The
answer is a preview of up to 24 products (`&limit=24`); `&q=WORDS` searches
inside the shop. A 404 means no food from this shop was found in Shop's
catalog.

A recipe page as Grocery Cart reads it:

```sh
curl -s https://api.peristyle.io/v1/tools/recipe-check \
  -H 'Content-Type: application/json' -d '{"url":"https://STORE/blogs/recipes/a-recipe"}'
```

A store behind a storefront password answers none of these.

## From inside: read-only Admin queries

These need a token the owner has given you with `read_products`,
`read_publications` and `read_shipping`. Field names are from the Admin GraphQL
API as of late 2026; if one is refused, check the current Admin API reference
for the store's API version before trying another.

Products, with what Shopify Catalog and both Peristyle surfaces read. Page
through with `pageInfo`:

```graphql
query Products($first: Int!, $after: String) {
  products(first: $first, after: $after, query: "status:active") {
    pageInfo { hasNextPage endCursor }
    nodes {
      id title handle vendor status onlineStoreUrl publishedAt
      description
      category { fullName }
      featuredImage { url }
      mediaCount { count }
      hidden: metafield(namespace: "seo", key: "hidden") { value }
      options { name optionValues { name } }
      resourcePublicationsV2(first: 10) { nodes { isPublished publication { name } } }
      variants(first: 20) { nodes { id title price compareAtPrice availableForSale image { url } } }
    }
  }
}
```

From this, per product:

For every store:

- Published to `Online Store`, or a `publishedAt` date? (Shopify Catalog, and
  Grocery Cart. `onlineStoreUrl` is null for every product while the store has
  a storefront password, so don't judge by it alone.)
- A `category`, and not one Shopify Catalog leaves out?
- A title, at least one image, and a price above zero?
- A `hidden` value of 1? That product is kept from agents and search engines.
  Ask the owner whether it is meant to be.
- A description that states the product's facts, and how long it is?
- Option values that read as what they are, and not as short codes?
- At least one variant `availableForSale`?
- A `compareAtPrice` above the price only where the owner means a sale?

For a food store, also:

- Published to `Shop`? (Peristyle Market.)
- A food `category`?
- A size that can be read in the variant title or the product title?
- The food's name as the last part of the title?
- Words that leave it out of the Market (subscription, gift card, alcohol)?

Policies:

```graphql
{ shop { shopPolicies { type url } } }
```

Terms of service, privacy policy, and refund policy should each be there. A
shipping policy is counted by Shopify's listing check too.

Guest checkout and Shop Pay:

```graphql
{ shop { customerAccountsV2 { loginRequiredAtCheckout }
         paymentSettings { supportedDigitalWallets } } }
```

`loginRequiredAtCheckout: true` means checkouts inside an AI channel can't be
used, and Peristyle Market can't read delivery and tells shoppers the shop asks
them to sign in.

Shipping rate names:

```graphql
{ deliveryProfiles(first: 10) { nodes { name profileLocationGroups {
    locationGroupZones(first: 10) { nodes { zone { name } methodDefinitions(first: 20) {
      nodes { name active } } } } } } } }
```

For each active rate name: does it say how long delivery takes? Is it a pickup
or a local delivery listed as a shipping rate? Does it carry its minimum and
order-by day? Is it wholesale, subscription or members-only? And is there at
least one flat, price-based or weight-based rate, since Shopify Catalog passes
on only those?

Recipe pages: list blog articles and pages (`articles`, `pages`, with
`read_content`), then judge each from its public address with the recipe check
above. The markup is in the rendered page, not in the article's fields.

## Changes, after the owner approves

These need `write_products` (and `write_publications` to publish to a
channel). Use the mutation the store's API version documents; the names below
are where to look, not a contract. Confirm each against the current Admin API
reference before running it.

| Change | Where to look |
| --- | --- |
| Product title, category, description | `productUpdate` |
| Option value names ("Small" to "8 oz") | `productOptionUpdate` |
| Compare-at price | `productVariantsBulkUpdate` |
| Publish to the Online Store or the Shop channel | `publishablePublish` with that publication's id |

How to apply them:

- One part's approved list at a time. Not a product the owner didn't see in the
  list.
- Before each mutation, read the current value and write it down beside the new
  one. That file is the owner's way back.
- After each batch, read the products again and confirm the store has what the
  list says. Report any that failed, with Shopify's error.
- A changed option value changes the variant's title on the storefront, in the
  cart and on new orders. A changed product title changes it everywhere the
  product is shown. The handle and the product's address don't change unless
  you change them: don't.
- Never set a price, an inventory quantity or a product's status.

## What has no API

The Agentic page's channel settings and catalog mapping, the knowledge base,
the brand kit (Settings > Brand), local pickup and local delivery, and the
entries under "Your products in recipes" in the Peristyle Grocery Cart app. The
owner sets these by hand. Give them the exact values to enter.
