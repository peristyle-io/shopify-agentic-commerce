# Peristyle Grocery Cart: how the store's products fill recipes

For a store that sells food. Peristyle Grocery Cart is a Shopify app that
turns a recipe into a cart, with the store's own products in it first.

## Contents

- What the app does on the storefront
- How a recipe line finds one of the store's products
- Step 1: the product's name is the last part of its title
- Step 2: the products for ingredients
- Step 3: each product can go in the cart
- Step 4: the app's page, when it is installed
- What a shopper sees for each product

## What the app does on the storefront

Two buttons, placed where the shopper already decides, and nothing else: no
widget in the corner of the store, no app embed to switch on.

- **Shop with recipe**, under Add to cart on a product page. A tap shows
  recipes that use the product. Choosing one lays out everything it needs.
- **Buy Ingredients**, on a recipe post or page. A tap lays out everything the
  recipe needs.

Either way the shopper sees one page, filled in this order:

1. **This store's products**, added to this store's own cart. The sale stays on
   the store's checkout.
2. **Kroger or Walmart**, for what this store doesn't sell, and only the ones
   the owner turned on. With neither on, those lines are listed as "Also
   needed".

Another Shopify store's products show only if the owner adds it under Partner
stores and that store approves in its own copy of the app. The partner gets the
sale. Never add or approve a partner without the owner's say-so.

The buttons show once the store has an active plan. On Growth,
the page the buttons open also has an "Ask for changes" box: the shopper can
take something out, swap a product, change amounts or servings, or add what's
missing, and the list changes on screen.

## How a recipe line finds one of the store's products

For each ingredient line of a recipe ("4 lion's mane steaks", "2 tbsp wildflower
honey"), in this order:

1. **A product the owner picked for that ingredient.** The owner writes an
   ingredient ("lion's mane steak") and picks the variants that fill it. The
   pick applies to every line that contains all of the ingredient's words. When
   two picks fit, the one with more words wins.
2. **A strict match on the title, when automatic matching is on.** Every word
   of the line is in the product's title, and both end on the same word. A
   one-word line ("steak", "salt") matches only a product whose whole title is
   that word.
3. **The product's name, also only with automatic matching on.** The product's
   name is everything after the last dash or bar in its title (" - " or " | ",
   with a space on each side), without sizes. The product fills a line when
   every word of that name is in the line. A one-word name must also be the
   last word of the line: "Honey" fills "1 cup honey", not "honey mustard
   dressing".

Plurals, capitals and apostrophes don't matter. Sizes and words like "of" and
"with" are ignored. A sold-out variant gives way to the next one in stock; when
all are sold out the line goes on to the grocery store, or to "Also needed".

What this means in practice, checked against the matcher:

| Title | Line | Fills it? |
| --- | --- | --- |
| Korean BBQ - Lion's Mane Steak | 4 lion's mane steaks | Yes |
| Red Wine Reserve - Lion's Mane Mushroom Steak, 8 oz | 4 lion's mane steaks | Yes, by the strict match: every word of the line is in the title and both end on "steak" |
| Korean BBQ - Lion's Mane Steak | 1 lb lion's mane mushroom steak, sliced | Yes, by name: "lion's mane steak" is all in the line |
| Lion's Mane Steak - Korean BBQ | 4 lion's mane steaks | No. The title ends on "BBQ", and the name reads as "Korean BBQ" |
| Wildflower Honey, 12 oz | 2 tbsp wildflower honey | Yes |
| Wildflower Honey, 12 oz | 1 cup honey | No. The owner picks this product for "honey" |
| Wildflower Honey - 12 oz | 1 tbsp raw wildflower honey | No. The part after the dash is a size, so the product has no name. As "Wildflower Honey, 12 oz" it fills this line |

## Step 1: the product's name is the last part of its title

Check every product a recipe could call for.

- **The food comes last.** A line, flavor or brand goes before the dash or bar,
  the food after it: "Korean BBQ - Lion's Mane Steak", "Smith Farm | Ground
  Beef". The dash or bar needs a space on each side. If the title has neither,
  the whole title is the name, which is fine when the title is the food:
  "Wildflower Honey".
- **The size goes after a comma, in parentheses, or in the variant option.**
  "Wildflower Honey, 12 oz". Never as its own part after a dash: "Wildflower
  Honey - 12 oz" leaves the product with no name to match.
- **Keep container words out of the name.** "Honey, 1 lb jar" makes "jar" part
  of what a recipe line must say. Put "Jar" in the option label or leave it
  out.
- **Name it the way an ingredient list would.** Every extra word in the name is
  a word a recipe line must also contain. "Lion's Mane Steak" fills more lines
  than "Lion's Mane Mushroom Steak". Don't cut a word the brand wants; cover
  the shorter wording with a pick in step 2.
- **The name is also what finds recipes.** "Shop with recipe" searches recipes
  by this name when the product has no pick. A product named "The Golden Hour"
  finds none.

These agree with the Market's title rules (`peristyle-market.md`, "Name
products the way people ask for them"). Rewrite each
title once, for both. Always show the owner the before and after, and keep the
brand's own words.

## Step 2: the products for ingredients

The owner enters these in the app, under **Your products in recipes**: the
field "Ingredient, as recipes name it", then **Pick products**. An agent can't
enter them. Draft the list so the owner can enter it in a few minutes:

| Ingredient, as recipes name it | Products to pick | Why |
| --- | --- | --- |
| lion's mane steak | Korean BBQ, Red Wine Reserve, Caribbean Jerk (all variants) | Recipes say "lion's mane steaks"; the titles say more |
| honey | Wildflower Honey, 12 oz | The plain word recipes use |

How to choose the words:

- Use the shortest wording a recipe would use that is still this product and
  nothing else the store sells.
- A pick takes every line that contains its words. "honey" also takes "honey
  mustard dressing" and "hot honey". When that is wrong for the store, use two
  words ("wildflower honey") or tell the owner the trade.
- When several variants are picked, the one whose title shares the most words
  with the line is offered: "Caribbean jerk lion's mane steak" gets the
  Caribbean Jerk one. Pick every flavor and size that could fill the line.
- Don't pick a product for an ingredient it isn't. A steak seasoning is not
  "steak".

Also tell the owner whether to keep **Also match my other products to recipes
automatically** on (under Options). On is right for most stores. Off is right
when product names are loose and the owner would rather only the picks count.

## Step 3: each product can go in the cart

For the store's own lines the app reads the store's products with the access
the owner gave at install (read products, nothing else). A product is offered
when it is:

- **Active**, and **published to the Online Store**. A product that is only on
  Shop or only on point of sale can't be added to the storefront's cart.
- **In stock** for at least one variant.

And it reads well when:

- **The variant title is the size** ("8 oz", "2 Pack"). It is shown to the
  shopper as the size. "Default Title" shows nothing, which is fine for a
  product with one size named in its title.
- **The variant has its own photo**, or the product has a featured image.
- **The vendor is the brand's name.** It is shown as the brand.
- **A real markdown uses the compare-at price.** It shows as on sale.

## Step 4: the app's page, when it is installed

The app opens inside the Shopify admin (Apps > Peristyle Grocery Cart). Opening
it once connects the store; there is no token to paste. Walk the owner through
it top to bottom:

1. **Plan.** Shoppers see the buttons once the store has an active plan.
   **Choose a plan** or **Change plan** opens Shopify's plan page. Billing is
   through Shopify. Don't choose a plan for the owner.
2. **Set up your storefront.** Three steps. The first two are buttons that open
   the theme editor at the right place. The owner saves in the editor after each.
   - "1. Add 'Shop with recipe' to product pages": **Add to product page**.
   - "2. Add 'Buy Ingredients' to recipe posts": **Add to blog posts**. The
     block can also be added to pages and product pages in the theme editor.
   - "3. Choose grocery stores (optional)": Kroger, Walmart, both or neither.
     Both start off, and it is the owner's choice. With neither, shoppers see a
     list of what else the recipe needs.
3. **Your products in recipes.** The list from step 2.
4. **Options.** Automatic matching and a **Note for shoppers** (up to 300
   characters: shipping limits, minimums, pickup days).

The buttons copy the theme's own Add to cart button. Their label, style and
colors are settings on each block in the theme editor. The bottom of the app's
page says how many of the store's recipes are indexed; if it says none and the
store has recipes, go to `recipe-markup.md`.

Then test as a shopper: open a product page, tap **Shop with recipe**, choose a
recipe, and check that the store's own products are the first group and go into
the store's cart.

## What a shopper sees for each product

| Shown | Comes from |
| --- | --- |
| Name | Product title |
| Brand | Vendor |
| Size | Variant title |
| Price, and "on sale" | Variant price and compare-at price |
| Photo | Variant image, else the product's featured image |
| In stock | The variant is available for sale |
