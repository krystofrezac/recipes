# AGENTS.md

Rules for this Cooklang recipe collection. Target tool: [CookCLI](https://cooklang.org/cli/) (`cook`), spec: <https://cooklang.org/docs/spec/>.

## Files

- One recipe per `.cook` file, filename in `kebab-case`.
- Put a recipe image next to it with the same file stem: `<name>.jpg`, `<name>.webp`, or `<name>.png` (CookCLI picks it up).
- Keep YAML front matter at the top.
- Use the [canonical metadata](https://cooklang.org/docs/conventions/#canonical-metadata) keys for common fields: `title`, `servings`, `time`, `tags`, `course`, `cuisine`, `difficulty`, `image`.
- Always set `title` and `servings`. Add the other canonical keys when they are known.
- Do not include `author` or `source`.
- Do not add `original_title` or any other custom metadata keys. Keep the front matter to canonical keys only.

## Steps

- One step = one action, or a short run of actions done immediately one after another.
- Use short, simple sentences in the imperative. Common words only.
- No parallel work. Never write "meanwhile" or "while it cooks" — finish an action, then start the next step.
- Split long source steps into prep, cooking, resting, and assembly.
- Do not mix separate phases in one step (e.g. frying chicken and boiling pasta).
- Keep each step to roughly 1–3 actions. If it needs "and then", consider a new step.

## Ingredients

- Define each ingredient inline at first use: `@name{quantity%unit}`. Omit the unit for counts.
- Use the base form of the name, lowercase unless it is a proper noun or a brand.
- Quantities use a dot and fractions: `1.5`, `1/2`, `1/2-1`. Never a decimal comma.
- Put preparation notes right after the braces, with no space: `@garlic{1%clove}(minced)`.
- After an ingredient is defined, write later mentions as plain text. Re-tag it only when a later stage needs its own amount (e.g. flour for the dough and flour for the crumble, or sugar for the pickles and sugar for the beef).
- For "to taste", use empty braces: `@salt{}`.
- Cookware uses the base form: `#pan{}`, `#pie dish{}`.
- Timers: `~{5%minutes}`, ranges allowed: `~{3-4%minutes}`.
- CookCLI runs the parser with **no extensions**. Do not use `@&`, `@-`, `@@`, or other extension syntax.

## Language and units

- Recipes are written in English. Translate source recipes; keep brand names as they are.
- Keep quantities and units faithful to the source. Use metric units: `g`, `ml`, `tbsp`, `tsp`.
- Do not invent amounts that are missing in the source; use empty braces for "to taste".

## Validation

- `cook doctor validate` must pass **without any warnings** — not just with a zero exit code. Fix every warning before committing; do not ignore or suppress it.
- Braces are balanced, and every ingredient, cookware, and timer is closed.
- Front matter is valid YAML.
