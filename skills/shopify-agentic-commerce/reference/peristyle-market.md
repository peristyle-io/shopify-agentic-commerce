# Peristyle Market: what is read, and how to set it

For a store that sells food. Peristyle Market is a farmers market of
independent food shops on Shopify, for shoppers and the agents shopping for
them. It reads a shop from Shop's catalog and the shop's own checkout, live.

Six sections, in the order that matters. Each item says what to check, where
it is set, and what the Market does with it. The live guide is at
https://app.peristyle.io/market/integration (Markdown at
`/market/integration.md`); where it differs from this file, the page wins.

## Contents

- What a shopper sees, and where it comes from
- Be in Shop's catalog
- Name products the way people ask for them
- Fill in the brand kit
- Say where the store is
- Set delivery up the way it really works
- Take Shop Pay
- What isn't read
- What you can change, and what only the owner can

## What a shopper sees, and where it comes from

| On the stall | Comes from |
| --- | --- |
| The store's logo, colors and slogan | Settings > Brand |
| Based in Indianapolis, IN · 12 mi | The store's locations, or what the store says about itself |
| Wildflower Honey · 12 oz · $9.00 · $0.75/oz | Product title, variant option and price |
| On sale, was $11.00 | Compare-at price |
| Local delivery $5.00 · Free shipping over $75. | The rates the store's own checkout returns |
| Pay with Shop Pay | Settings > Payments |

## Be in Shop's catalog

The Market has no sign-up form. It finds shops by searching Shopify's Shop
catalog for food, the season's staples first, so a shop appears when its
products do.

| Check | Where | Why |
| --- | --- | --- |
| Every product the owner wants sold is published to the Shop channel. | Sales channels > Shop; or each product's Publishing card | That is the catalog the Market searches. A product that isn't there can't be found and can't be checked out. |
| Each product sits in a food category. | Products > a product > Category | The Market asks Shop for food and drink first, using Shopify's own categories. |
| Inventory is true. | Products > Inventory | Sold-out products are left out. Every line is checked again when a basket checks out, and one that has gone is refused there, in front of the shopper. |
| One-time purchases have their own listings. | Products | A product whose title or option says subscription, subscribe, auto-ship, auto-renew, prepaid, gift card or membership is left out. If the only way to buy the honey is a product called "Honey Subscription", the honey isn't in the Market. |
| The owner knows what the Market doesn't carry. | | Alcohol and tobacco are never shown; only those products are hidden. A shop with nicotine, CBD, THC, kratom or similar products among its results is left out whole. |

Notes for the agent:

- Point-of-sale modifiers and internal items should be off both Shop and Online
  Store. Don't publish those. Ask the owner about any active product that looks
  like one (a "Tip", a "Bag fee", a test product).
- A food that names a drink is still food when the food word comes last: "Rum
  Cake", "Red Wine Vinegar" and "Bourbon Bacon" are shown. "Coffee Liqueur"
  isn't. Cooking wine, mirin and anything marked non-alcoholic are shown. If a
  food is being read as a drink, the fix is to end the title on the food.
- The words that hide a whole shop are also read in descriptions. Tobacco as a
  tasting note in a description ("notes of cocoa and tobacco") hides nothing.

## Name products the way people ask for them

Search reads product titles, shop names and places. It doesn't read
descriptions, tags, product types or vendors.

| Check | Where | Why |
| --- | --- | --- |
| The title says the food. | Products > Title | "Wildflower Honey" is found by a search for honey. "The Golden Hour" is not, whatever its description says. |
| The size is in the variant option, or the title. | Products > Variants | The size is read to show a price per ounce or pound and to compare like with like. With no readable size there is no unit price and the product ranks a little lower. |
| A multipack or case says so. | Title or option | "6 Pack" or "Case of 12" means a shopper asking for one jar is offered one jar first, and the case goes to the shopper who wants it. |
| Earned claims are in the title. | Title | Organic, grass-fed, pasture-raised, wild-caught, non-GMO and regenerative are noticed in a title, lift the product, and are given to the shopper as the reason for the pick. Claims in a description aren't read. |
| Real markdowns use the compare-at price. | Products > Pricing | The product shows as on sale beside its regular price and comes up under the On sale filter. |
| The first photo is clear. | Products > Media | The Market shows the variant's first image, or else the product's, straight from Shopify. |

### Sizes that can be read

The variant's option label is read first, then the title.

- Read: `12 oz`, `12oz`, `1 lb`, `2 lbs`, `500 g`, `1 kg`, `8 fl oz`, `750 ml`,
  `1 L`, `1 qt`, `1 pint`, `1 gallon`, `1/2 lb`, `half pound`, `1.75-2 lb`
  (read as the middle of the range).
- Not read as a size: `Small`, `Large`, `Regular`, `Jar`, `Family size`, a
  count alone (`6 count` is one pack: eggs and tortillas are sold that way).
- Read as no fixed size: anything with `per lb`, `/lb`, `avg` or `approx`. A
  product sold by a weight range should state the range ("1.75-2 lb") and
  leave "approx." out.
- Read as several units: `6 Pack`, `Case of 12`, `Pack of 3`, `3 x 200 ml`,
  `[6]`, `Twin Pack`, `Duo`, `Trio`. Read as a bulk buy: value pack, family
  pack, bulk, catering, wholesale, food service.

So an option named "Size" with values "Small" and "Large" gives no unit price.
Values "8 oz" and "16 oz" do. Changing option values changes what shoppers see
on the store's own product page too: show the owner the before and after.

### Words that move a product down

Tell the owner about these. Don't remove a word that is true.

- **Pre-order** in the title: ranks lower and is shown as shipping later.
- **A flavor the shopper didn't ask for**: a shopper asking for honey is shown
  plain honey before "Bourbon Barrel Honey". The flavored one still comes up
  for a shopper who asks for it. Nothing to fix; it is why a store's plain
  product should be named plainly.
- **Sugar-free, keto, imitation, "-style", vegan, plant-based, gluten-free**:
  read as a stand-in when the shopper asked for the ordinary item, and as the
  item itself when they asked for that. Nothing to fix when the word is true.

### Rewriting a title

Keep the name. Add what is missing. Examples:

| Before | After | What changed |
| --- | --- | --- |
| The Golden Hour | The Golden Hour - Wildflower Honey | The food is named; the brand's name for it stays |
| Wildflower Honey (variant "Small") | Wildflower Honey, variant "8 oz" | The size can be read |
| Ground Beef approx 1 lb | Ground Beef, 1 lb | A fixed pack; only if the owner confirms the pack is 1 lb |
| Honey 12oz x6 | Wildflower Honey, 12 oz, 6 Pack | The food, the unit size and the count each read |

When the store also uses Grocery Cart, the food's name must be the last part of
the title. See `peristyle-grocery-cart.md` before rewriting any title: the two sets of
rules agree, and a title should be rewritten once.

## Fill in the brand kit

Each shop is a stall. With a brand kit the stall wears the store's logo and
colors. Without one it gets a color scheme picked from the shop's name.

| Check | Where | Why |
| --- | --- | --- |
| A logo and a square logo. | Settings > Brand | The logo heads the stall. The square one is used where space is tight. |
| Primary and secondary colors, each with a background and a foreground. | Settings > Brand | They paint the stall's board and awning. The shop's name is set in the foreground color, so it must read on the background. |
| A slogan, and a short description that names the store's city or state. | Settings > Brand | Both are read for where the shop is. A shop that says "Indiana" there comes up for shoppers in Indiana even before its address is known. |

The brand kit has no Admin API. The owner sets it by hand. Read it with the
Storefront query in `admin-api.md`, say what is missing, and draft the slogan
and short description from the store's own About page for the owner to paste.
Don't write a slogan the brand doesn't already use without saying it is new.

## Say where the store is

Every product in the Market says where it comes from: "Based in Lafayette, IN ·
56 mi", or "Pickup in Muncie, IN · 44 mi". Shops within 100 miles of a shopper
come first. A shop the Market can't place shows no place, comes last for a
shopper with a ZIP, and drops out when they filter by distance. The Market
looks in this order and stops at the first answer.

| Check | Where | Why |
| --- | --- | --- |
| Local pickup is on at each place people can collect an order. | Settings > Shipping and delivery > Local pickup | The nearest one is shown as "Pickup in" the town, with the distance from the shopper. |
| The places the store sells in person are locations: a farm store, a market stand. | Settings > Locations, and Shopify POS | Stores publish these to shopping agents, and the Market asks for them when there is no pickup location. |
| The city, state and ZIP are where the store says who it is. | Contact page, About page, policies | Failing the two above, the Market asks the store's own assistant where the business is based, and it answers from what the store says publicly. A ZIP that isn't in the state named is ignored. |
| The place is named wherever it is true. | Shop name, product titles | A state or city in the shop's name or a product title ("Indiana Wildflower Honey") is searchable and marks the shop as from there. |

Don't turn on local pickup at a place where nobody can collect an order just to
be placed. The third row places a shop that ships only.

## Set delivery up the way it really works

When a shopper opens their basket, the Market asks the store's checkout how the
order reaches their ZIP and what that costs, and shows only what the checkout
says. Clear settings become a clear line in the basket. Unclear ones become a
warning, or "couldn't tell".

| Check | Where | Why |
| --- | --- | --- |
| Pickup and local delivery use Shopify's Local pickup and Local delivery, not a shipping rate named after them. | Settings > Shipping and delivery | A free shipping rate called "Farm pickup" offers a pickup in Michigan to a shopper in Indianapolis as though it shipped. These are spotted by name and doubted when the shop is more than 60 miles away or can't be placed. |
| Rate names or descriptions say how long delivery takes. | Shipping rates > Rate name | "2-Day", "Overnight" and "3-5 business days" are the only way arrival time is known. "Standard" and "Ground" say nothing. For food that spoils, the shopper is warned when the cheapest way takes more than two days. |
| Minimums and order-by days are in the rate name. | Rate name | "Local delivery ($30 minimum)" and "Order by Wednesday" are read and passed on, so a basket under the minimum is told before checkout. |
| Free shipping is a rate at checkout, not only a banner. | Shipping rates | The Market asks the checkout what bigger orders cost to send and tells the shopper where delivery gets free or cheaper. Nothing is read from a banner on the site. |
| Guests can check out. | Settings > Customer accounts | If checkout needs an account, delivery can't be read, and the shopper is told the shop asks them to sign in. |
| Wholesale, subscription and members-only rates are out of the public checkout. | Shipping rates | Rates with those words are doubted and reach the shopper with a warning. |
| A small order has a way that makes sense. | Shipping rates | When shipping costs more than the food, the shopper is told so. A flat rate, local delivery or a free-shipping size keeps a single jar worth buying. |

Shipping settings decide what the store charges every customer, not only the
Market's. Read them and report. Propose rate name changes (a name is safe to
change; an amount is the owner's decision) and leave amounts, zones and
minimums to the owner.

## Take Shop Pay

Shoppers pay on Shopify's checkout. The order, the customer, the prices,
shipping and tax are the store's. Peristyle never takes the payment.

| Check | Where | Why |
| --- | --- | --- |
| Shop Pay is on. | Settings > Payments | Shopify's single checkout across shops needs it. With Shop Pay, the store's part of a basket is paid together with the other shops'. Without it, the shopper pays for the store's items in a second checkout. |

A development store has no live payments and will show Shop Pay as off.

## What isn't read

So no effort goes there for the Market's sake. Shopify's AI channels read
some of these, descriptions above all: see `shopify-ai-channels.md`.

- Product descriptions, for search or ranking. They are read only to keep out
  what the Market doesn't carry.
- Tags, product types, vendors and metafields.
- Structured data or other markup on the store's own website. (Grocery Cart
  does read Recipe markup: see `recipe-markup.md`.)
- Ratings, for ranking. They are shown and change nothing about the order.

## What you can change, and what only the owner can

| Thing | An agent with product write access | Owner by hand |
| --- | --- | --- |
| Publishing to Shop, category, title, option values, compare-at price | Yes, after approval | Yes |
| Inventory counts, prices | No: the owner's numbers | Yes |
| Brand kit | No API | Yes |
| Local pickup, local delivery, locations | Read only here | Yes |
| Shipping rate names | Propose; apply only on a clear go | Yes |
| Customer accounts, Shop Pay | Read only | Yes |
| Contact and About page text | Draft the sentence; the owner publishes | Yes |
