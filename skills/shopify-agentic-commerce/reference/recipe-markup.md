# Recipes: markup Grocery Cart can read

## Contents

- Why markup
- What is read
- Writing ingredient lines
- Finding and checking the store's recipes
- Adding the markup to a Shopify theme
- After it is published

## Why markup

Grocery Cart learns a store's recipes from schema.org Recipe markup: a JSON-LD
block (`<script type="application/ld+json">`) in the page. Two things depend on
it:

- **Peristyle indexes a store's recipes from this markup.** The indexed recipes
  are the ones "Shop with recipe" shows on product pages. A recipe with no
  markup can't be indexed.
- **"Buy Ingredients" reads the ingredient list from the same markup** when a
  shopper taps it. On a page without markup the button can't list the
  ingredients: it can only search for the recipe by its title.

Most Shopify themes output Article markup for a blog post and nothing for the
recipe in it. A recipe written only as paragraphs in the post body has no
ingredient list a program can trust.

## What is read

| Property | Needed? | Used for |
| --- | --- | --- |
| `@type: "Recipe"` | Required | Finding the recipe. It can sit at the top level, inside `@graph`, or as the `mainEntity` of another node |
| `name` | Required | The recipe's title |
| `recipeIngredient` | Required | The shopping list: an array, one ingredient per string |
| `recipeInstructions` | Recommended | The steps: strings or `HowToStep` items |
| `image` | Recommended | The recipe's photo on its card |
| `author` | Recommended | Who is credited. Use the brand's name and site |
| `recipeYield` | Recommended | Servings |
| `prepTime`, `cookTime`, `totalTime` | Optional | Times, as ISO 8601 durations ("PT30M") |
| `description`, `datePublished`, `recipeCuisine`, `recipeCategory`, `keywords`, `suitableForDiet` | Optional | Shown or used in recipe search |

One Recipe per page. A roundup page that links to ten recipes carries none, and
that is correct.

## Writing ingredient lines

Each string in `recipeIngredient` is matched to a product on its own, so each
one should be one thing to buy.

- **One ingredient per line, amount first**: "2 tbsp wildflower honey", "1 lb
  ground beef", "4 lion's mane steaks".
- **Name the store's own products the way their titles do.** If the product is
  "Korean BBQ - Lion's Mane Steak", write "4 lion's mane steaks", or "4 Korean
  BBQ lion's mane steaks" to get that flavor. That is what puts the store's
  product in the store's cart (see `peristyle-grocery-cart.md`).
- **No headings in the list.** "For the sauce:" is not an ingredient. Put
  group headings in the page's text, not in `recipeIngredient`.
- **Notes after a comma**: "1 onion, diced". Keep "optional" and substitutions
  short, or in the steps.
- **Two things, two lines.** "Salt and pepper" is fine as one. "Butter and 2
  cups flour" is two.

The lines in the markup must be the recipe's real ingredients, the same ones a
reader sees on the page. Don't add a product to a recipe's markup that the
recipe doesn't use.

## Finding and checking the store's recipes

1. List the store's blog posts and pages that are recipes: ones with an
   ingredient list in the body. Blogs named Recipes, Kitchen or Journal are the
   usual place. Ask the owner if it isn't clear.
2. For a few of them, check the page as Grocery Cart reads it:

   ```sh
   curl -s https://api.peristyle.io/v1/tools/recipe-check \
     -H 'Content-Type: application/json' -d '{"url":"https://STORE/blogs/recipes/a-recipe"}'
   ```

   The answer has a `status` (`shoppable`, `partial`, `not_shoppable`,
   `unreachable` or `blocked`), a `message`, `checks` (each `required` or
   `recommended`, `ok` or not, with a `detail`), the ingredient lines as parsed,
   and `parse_rate`: the share of lines that read as something to shop for.
   Three checks are required: the page can be fetched, it has Recipe markup,
   and the markup has ingredients. `blocked` means the store turned
   PeristyleBot away (a bot rule or a firewall), which the owner can allow. It
   is rate limited, so sample; pages built from the same template pass or fail
   together. Peristyle records the domain checked and the result, nothing
   else. A store behind a password can't be read.
3. Report: how many recipe pages, how many carry Recipe markup, and for the
   ones that do, which lines didn't parse.

## Adding the markup to a Shopify theme

There are three ways. Prefer the first that fits the store.

**A recipe app or theme that already outputs it.** If the store uses a recipe
app, check its pages first: many output Recipe markup and nothing needs adding.
If a page has it and lines are wrong, fix the lines in that app.

**Metafields plus a Custom Liquid block.** Needs no theme code edit, and the
owner keeps writing recipes in the admin.

1. In Settings > Custom data > Blog posts, add definitions:
   - `custom.recipe_ingredients`: single line text, list of values
   - `custom.recipe_steps`: single line text (or multi-line), list of values
   - `custom.recipe_yield`: single line text ("4 servings")
   - `custom.recipe_total_time`: single line text, an ISO 8601 duration ("PT30M")
2. Fill them in on each recipe post, copying the ingredient list from the post
   itself, one ingredient per value.
3. In the theme editor, open the blog post template and add a **Custom Liquid**
   section with this, adjusted to the store:

```liquid
{%- assign ingredients = article.metafields.custom.recipe_ingredients.value -%}
{%- if ingredients != blank -%}
  {%- assign steps = article.metafields.custom.recipe_steps.value -%}
  <script type="application/ld+json">
  {
    "@context": "https://schema.org",
    "@type": "Recipe",
    "name": {{ article.title | json }},
    "author": { "@type": "Organization", "name": {{ shop.name | json }}, "url": {{ shop.url | json }} },
    "datePublished": {{ article.published_at | date: "%Y-%m-%d" | json }},
    {%- if article.image %}
    "image": {{ article.image | image_url: width: 1200 | prepend: "https:" | json }},
    {%- endif %}
    {%- if article.excerpt != blank %}
    "description": {{ article.excerpt | strip_html | strip | json }},
    {%- endif %}
    {%- if article.metafields.custom.recipe_yield.value != blank %}
    "recipeYield": {{ article.metafields.custom.recipe_yield.value | json }},
    {%- endif %}
    {%- if article.metafields.custom.recipe_total_time.value != blank %}
    "totalTime": {{ article.metafields.custom.recipe_total_time.value | json }},
    {%- endif %}
    {%- if steps != blank %}
    "recipeInstructions": [
      {%- for step in steps %}
      { "@type": "HowToStep", "text": {{ step | json }} }{% unless forloop.last %},{% endunless %}
      {%- endfor %}
    ],
    {%- endif %}
    "recipeIngredient": {{ ingredients | json }}
  }
  </script>
{%- endif -%}
```

The block prints nothing on a post with no ingredients filled in, so ordinary
blog posts are untouched. It is a starting point: the theme's own objects and
the metafield names can differ, and the result must be checked (below) before
it is called done. Recipes kept on pages instead of blog posts use `page` in
place of `article`, with definitions under Pages.

**A theme code edit** (a snippet rendered from the article template) does the
same and belongs to whoever maintains the theme. Propose it; don't edit a live
theme. Work on a duplicate theme and let the owner publish it.

Whichever way, the ingredient list a reader sees and the one in the markup
should come from the same place, so they can't drift apart. With the metafield
way, the theme can also print the visible list from the metafield.

## After it is published

1. Run the recipe check on a page that was changed. `status` should be
   `shoppable`, with every `required` check `ok`.
2. Paste the page's address into Google's Rich Results Test if the owner also
   wants it for search. That is a second opinion, not Peristyle's read.
3. With the app installed, open that recipe page and tap **Buy Ingredients**.
   The plan should start at once, with the store's own products as the first
   group.
4. The bottom of the app's page says how many of the store's recipes are
   indexed. "Buy Ingredients" works from the page's markup as soon as it is
   live. "Shop with recipe" shows the store's recipes once they are indexed. If
   the count is zero or hasn't moved once the markup is live, write to
   support@peristyle.io with the store's address and ask for its recipes to be
   indexed.
