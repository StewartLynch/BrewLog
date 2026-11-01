# Translation guidance

Read this file only for translation and localization tasks.

## Source language
English (en).

## Tone
Warm and friendly, like a good barista. Use the informal "you" where the language has one (tu, du, tú). Avoid slang that does not translate.

## Do not translate
- Bean names and roaster names (for example "Ethiopia Guji", "North Dock Coffee Roasters"). They are plain strings and are not in the catalog.
- The brand name "AeroPress".

## Glossary

| English | Notes |
|---|---|
| Brew | A single coffee made by the user. A noun in this app |
| Bloom | The first short pour that wets the grounds so they release gas. A coffee term, never the flower |
| Pour Over | Brewing method that pours hot water over grounds in a filter |
| Dose | The weight of ground coffee used |
| Pull a shot | Barista slang for making espresso |
| Favorite | A brew the user has starred |
## Language notes
- German (de): informal "du". German words run long, so keep button labels short.
- Arabic (ar): Modern Standard Arabic. Let the system format numbers. Do not type digits into the translation unless they are part of the placeholder.
## Technical rules
- Keep every placeholder (`%@`, `%lld`, `%1$@`) exactly as is. Reorder only with positional specifiers.
- Fill in the plural variations each language needs (for example one, few, many, other).
- Keep button labels short, and check them for truncation in the rendered UI.
- Do not change keys or source strings. Only add translations.
