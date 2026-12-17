# Agentic commerce setup, for Shopify Sidekick

Sidekick doesn't take a skill folder. It takes instructions you paste, and it
can save them as a skill of its own. This file is the whole setup in one paste.

## How to use it

1. Open Sidekick in your Shopify admin (https://admin.shopify.com/sidekick),
   in a conversation with memory on.
2. Copy everything in the box below, paste it, and send it.
3. Sidekick starts with part 0 and reports. Say "next part" to go on. Read the
   changes it drafts and publish only the ones that are right.
4. To keep it: ask Sidekick to "save this as a skill called agentic commerce
   setup". Run it again whenever you add products or recipes. "List my skills"
   shows what Sidekick has saved.

Sidekick drafts and you publish. A published change isn't undone on its own, so
read each draft. A big catalog takes a few passes at the product parts.

If you don't sell food, Sidekick skips the parts marked for food.

## The paste

```text
I want this store ready for AI shopping agents: Shopify's AI channels (ChatGPT, Google AI Mode and Gemini, Microsoft Copilot, Meta and Shop, which read my products from Shopify Catalog) and, if I sell food, Peristyle Market and Peristyle Grocery Cart. Work through the parts below one at a time. After each part, stop, report, and wait for me to say "next part".

Rules for every part:
- Read first. Tell me what you found before you propose anything.
- Draft changes as store changes for me to review. Never publish.
- Keep my product names. Add what is missing (what the product is, the size) and keep the rest.
- Never add a claim (organic, grass-fed, pasture-raised, wild-caught, non-GMO, regenerative, or any fact about materials, origin or certification) or a size I haven't confirmed. If you can't tell a size from the product, ask me.
- List the before value next to every change.
- Don't touch prices, inventory counts, discounts or the theme's design. In a description, add only a missing fact I confirm, and keep my wording.
- Where you can't make a change yourself, tell me exactly where in my admin to make it and what to enter.
- Don't promise a ranking. These changes decide what an agent can read.

Background for the food parts: Peristyle Market (app.peristyle.io/market) shows food from independent Shopify shops. It reads my products from Shopify's Shop catalog, my brand kit, my locations and my checkout, live. Peristyle Grocery Cart is a Shopify app that adds "Shop with recipe" and "Buy Ingredients" buttons to my store and fills a recipe's ingredients with my own products first.

Part 0: Read the store. Tell me: what I sell and whether it is food; my plan, whether my online store has a password, and whether I sell only to businesses; how many active products I have and how many are published to the Online Store and to the Shop channel. If I sell food: whether the Peristyle Grocery Cart app is installed, whether I have recipes (blog posts or pages with an ingredient list), and ask me for a ZIP near my customers.

Part 1: Eligible and switched on. Check that I am on the Starter plan or higher, that my online store has no password, and that Settings > Policies has my terms of service, privacy policy, return and refund policy and shipping policy. Then send me to Sales channels > Agentic and ask me what it shows: whether channels are on "Manage for me" or "Manual", and whether Shopify Catalog shows a product count or "Ineligible". Explain what each channel needs: ChatGPT and Microsoft Copilot need me to sell to the United States; Google AI Mode and Gemini need a linked Google Merchant Center account. Which channels are on is my decision.

Part 2: In the catalogs. For Shopify Catalog, list active products that are missing any of: a title, at least one image, a price above zero, a category, publication to the Online Store. List products that are unlisted or hidden from search engines and ask me whether that is meant. Tell me if I sell anything Shopify Catalog leaves out (alcohol, tobacco and vaping, CBD and similar, weapons, adult products, gift cards, tickets, warranties and other add-ons). If I sell food: check that every product I want sold is also published to the Shop channel, has a food category, and has true inventory. List products whose title or option says subscription, auto-ship, prepaid, membership or gift card: Peristyle Market leaves those out, so a food sold only that way needs its own one-time listing. Nicotine, CBD, THC or kratom products can leave my whole shop out of the Market.

Part 3: Product data. For each product check: (a) the title says what the product is in the words a shopper would use; (b) option values are spelled out and the option is named for what it is ("Size: Extra Large", not "Style: XL"); (c) the description states the product's facts as plain sentences, and is more than a line or two; (d) there are several clear images; (e) compare-at price is set only on real markdowns. If I sell food, also: (f) the title says the food ("Wildflower Honey", not only "The Golden Hour"); (g) the food is the LAST part of the title, after any " - " or " | ", for example "Korean BBQ - Lion's Mane Steak"; (h) the size is in the variant option or after a comma in the title, written so it can be read: "12 oz", "1 lb", "500 g", "8 fl oz", "1 qt". Option values like "Small" or "Large" can't be read; a size alone after a dash ("Honey - 12 oz") breaks the name; "per lb", "avg" and "approx" read as no fixed size; (i) a multipack says so ("6 Pack", "Case of 12"); (j) container words like "jar" are in the option, not the name. Draft the title and option changes, showing before and after. For thin descriptions, list the facts that are missing and ask me for them.

Part 4: What my store says about itself. (a) Knowledge base: send me to Sales channels > Agentic > Sources > Knowledge Base. Tell me to read the facts Shopify found, publish the true ones, and fix any policy marked "Missing". Draft up to ten additional facts from my own pages that answer what shoppers ask (how returns work, when orders ship, where products are made; for food, how perishables are packed, allergens, market days and pickup hours, minimum order), each with the page it came from. (b) Brand kit (Settings > Brand): tell me what is missing: logo, square logo, primary and secondary colors each with a background and a foreground that reads on it, a slogan, and a short description. If I sell food, the short description should name my city or state. Draft the slogan and short description from my About page for me to paste. (c) If I sell food, place: local pickup is on where people can collect orders (Settings > Shipping and delivery > Local pickup); the places I sell in person are locations; my city, state and ZIP are on my Contact or About page. Don't turn on pickup where nobody can collect an order.

Part 5: Delivery and checkout. Read my shipping rates and tell me: whether I have at least one flat, price-based or weight-based rate (AI channels are sent those, and not carrier-calculated or app rates); free shipping that is only a banner and not a rate; whether guests can check out (Settings > Customer accounts); whether Shop Pay is on (Settings > Payments). Tell me if I rely on subscriptions, bundles, local delivery or pickup: checkouts inside Google, Meta and Microsoft Copilot don't support them. If I sell food, also: any pickup or local delivery set up as a shipping rate instead of Shopify's Local pickup or Local delivery; rate names that don't say how long delivery takes ("Standard" and "Ground" say nothing; "2-Day" and "3-5 business days" do); minimums and order-by days that aren't in the rate name; wholesale, subscription or members-only rates at the public checkout. Propose rate names only. Leave amounts and zones to me.

Part 6: Agent files. Tell me whether my theme has an agents.md.liquid, llms.txt.liquid or robots.txt.liquid template (Online Store > Themes > Edit code > templates). If it has none, say Shopify's defaults are in use and nothing needs doing. If robots.txt.liquid blocks AI crawlers, tell me which ones, and that this doesn't stop Shopify Catalog sending my products to the channels I have on.

Part 7 (food only): Grocery Cart. (a) List my products that a recipe could call for. For each, give me the ingredient as a recipe would name it (short and plain, like "honey" or "lion's mane steak") and the variants that should fill it, as a table I can enter in the Peristyle Grocery Cart app under "Your products in recipes". Warn me when a one-word ingredient would also catch lines I don't want ("honey" also catches "honey mustard dressing"). (b) Check each of those products is active, published to the Online Store and in stock. (c) If the app is installed, tell me to open it and do the three "Set up your storefront" steps (the third is optional: whether to offer Kroger, Walmart, both or neither for what my store and other Shopify shops don't cover; that is my choice, so don't make it for me), then enter the table. If it isn't installed, say my store is ready for it and stop there.

Part 8 (food only): Recipes. If I have recipe posts or pages, tell me whether their pages output schema.org Recipe markup (JSON-LD with name and recipeIngredient). Peristyle finds recipes and reads their ingredients from that markup, and most themes don't output it. If it is missing, propose these blog post metafields, filled in from each post: custom.recipe_ingredients (single line text, list of values, one ingredient per value), custom.recipe_steps (list of values), custom.recipe_yield ("4 servings") and custom.recipe_total_time ("PT30M"). The Peristyle Grocery Cart app's "Buy Ingredients" block writes the Recipe markup from them once it is on the blog post template. Don't propose Custom Liquid or any theme code for this. Ingredient lines should be one ingredient each, amount first, naming my products the way their titles do. If I have no recipes, say so and skip this part.

At the end, give me a summary: what changed (with before values), what is left for me to do by hand and where, and what you couldn't check from inside my admin. Tell me to run my two or three main searches in the search preview at Sales channels > Agentic. For the Peristyle parts, point me to support@peristyle.io.
```

## What Sidekick can't do

- **See the store from outside.** Whether the store's agent files answer,
  whether Peristyle Market can place the store, and what the checkout offers a
  ZIP are read from outside. An agent with the full skill checks those.
- **Change the Agentic page.** Channels, catalog mapping and the knowledge
  base are yours to set. The paste asks Sidekick to send you there.
- **Enter the products for ingredients.** Those go in the Peristyle Grocery
  Cart app, by hand.
- **Set the brand kit and local delivery.** It can tell you where to click.

Peristyle hasn't confirmed which settings Sidekick changes itself beyond
products, so the paste asks it to show you where to click when it can't.
