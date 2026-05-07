# Handoff: BUSABA — Bangkok Modern Wardrobe (E-commerce Homepage)

## Overview

BUSABA is a Bangkok-based modern womenswear brand. This package contains the
**design reference for the homepage** of the BUSABA e-commerce site — a one-page
marketing/landing experience designed to introduce the brand, surface the
Spring/Summer 2026 collection, and drive shoppers into category and PDP flows.

The visual direction is editorial fashion: airy cream backgrounds, a deep
magenta/rose accent (lifted from the BUSABA logo), high-contrast serif display
type, and product photography on neutral backgrounds. Tone is calm, confident,
slightly poetic ("Soft edges, quiet strength").

## About the Design Files

The files in `design/` are **design references created in HTML** — a static
prototype showing the intended look, layout, and behavior. They are **not
production code to copy directly**.

Your job is to **recreate this homepage in the target codebase's environment**
(Next.js / Shopify Hydrogen / Vue / whatever the BUSABA site uses) using its
existing component library, routing, CMS bindings, and design tokens. If the
project is greenfield, pick the most appropriate framework — Next.js + Tailwind
is a reasonable default for an editorial e-comm site.

Treat the HTML/CSS as a spec, not a starting point. Lift colors, type ramps,
spacing, copy, and interaction behavior verbatim; rebuild the structure in
idiomatic framework code.

## Fidelity

**High-fidelity (hifi).** Final colors, typography, spacing, copy, product
imagery, and interactions are all locked. Recreate pixel-perfectly using the
codebase's existing libraries — but match the values in this doc rather than
substituting the codebase's defaults where they differ (e.g. don't swap the
display serif for the codebase's body font just because it's already loaded).

## Design Tokens

### Color

| Token        | Hex       | Usage                                                |
|--------------|-----------|------------------------------------------------------|
| `--rose`     | `#c9356f` | Primary accent (BUSABA brand magenta), CTAs, links   |
| `--rose-deep`| `#a72856` | Hover state for primary, eyebrow text                |
| `--rose-soft`| `#f7e3ec` | Soft pink fills (icon hover bg, decorative panels)   |
| `--rose-tint`| `#fdf4f8` | Lightest blush wash (alternate section bg)           |
| `--cream`    | `#fbf7f3` | Default page background                              |
| `--ink`      | `#1a1418` | Primary text, dark UI surfaces (announcement bar)    |
| `--ink-soft` | `#5a4a52` | Body text, secondary copy                            |
| `--line`     | `#ead7df` | Hairline borders, dividers                           |
| `--gold`     | `#b08a5b` | Reserved accent (rating stars, fine details)         |

### Typography

Three Google Fonts:

```html
<link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@400;500;600;700&family=Outfit:wght@300;400;500;600&family=Italiana&display=swap" rel="stylesheet">
```

| Role             | Family                | Notes                                             |
|------------------|-----------------------|---------------------------------------------------|
| Display          | **Italiana**          | Wordmark, hero title, section headlines. Wide tracking. |
| Editorial italic | **Cormorant Garamond**| Used as `<em>` inside Italiana display for accent words (italic, rose colored). |
| UI / body        | **Outfit** (300–600)  | Nav, buttons, body, product cards.               |

Type ramp (desktop):

| Use                | Family             | Size                  | Weight | Tracking | Line-ht |
|--------------------|--------------------|-----------------------|--------|----------|---------|
| Wordmark (header)  | Italiana           | 36px                  | 400    | 0.32em   | 1       |
| Hero H1            | Italiana           | clamp(48px, 7vw, 96px)| 400    | 0.02em   | 0.95    |
| Section H2         | Italiana           | clamp(36px, 4.5vw, 56px) | 400 | 0.02em   | 1       |
| Eyebrow            | Outfit             | 11px                  | 500    | 0.32em uppercase | — |
| Nav                | Outfit             | 13px                  | 400    | 0.14em uppercase | — |
| Body               | Outfit             | 14–16px               | 400    | normal   | 1.5     |
| Product name       | Outfit             | 14px                  | 500    | normal   | —       |
| Price              | Outfit             | 14px                  | 400    | normal   | —       |
| Button             | Outfit             | 13px                  | 500    | 0.18em uppercase | — |
| Announcement bar   | Outfit             | 12px                  | 400    | 0.18em uppercase | — |

The `<em>` accent pattern in headlines: serif italic (Cormorant), `color: var(--rose)`,
weight 400. Example: `Soft <em>edges,</em> quiet <em>strength.</em>`

### Spacing & Layout

- Page max-width container: **1440px**, centered.
- Section vertical padding: **80px** desktop / **56px** tablet / **48px** mobile.
- Section horizontal padding: **40px** desktop / **24px** tablet / **16px** mobile.
- Section internal grid gaps: **24–32px**.
- Border radius: cards **2–8px** (mostly square — editorial); buttons **999px** (pill); icon buttons **999px**.
- Hairlines: **1px solid var(--line)**.

### Shadows

Mostly flat. The two soft elevations used:

- Hero info card / floating chips: `0 10px 30px rgba(26, 20, 24, 0.08)`
- Mobile drawer panel: `0 0 60px rgba(0, 0, 0, 0.15)`

### Motion

- Hover transitions: `0.2s ease` on color, border-color, background, transform.
- Announcement bar / ticker: continuous horizontal marquee (`@keyframes slide`, ~30–40s loop, translateX -50%, doubled content for seamless loop).
- Product card hover: image scales `1.04`, "Quick view" overlay fades in.
- No scroll-triggered animations in this version.

## Page Structure (top to bottom)

Each section is tagged in the HTML with `data-screen-label="NN ..."`. Implement
in this order:

### 00 — Announcement Bar
- Full-width strip, `bg: --ink`, text `#f3e7ec`, 12px uppercase, 0.18em tracking.
- Three messages separated by `✦`, looping marquee:
  1. `✦ Free shipping on orders over ฿1,500`
  2. `✦ New arrivals every Friday`
  3. `✦ Visit our Ekkamai flagship`
- 9px vertical padding.

### 01 — Header (sticky)
- 3-column grid: nav (left) / centered wordmark (center) / actions (right).
- Background: `--cream`, bottom border `1px solid --line`. `position: sticky; top: 0; z-index: 50`.
- Nav links: `New In · Shop · Collections · Lookbook · About`. Underline-on-hover, color shifts to rose.
- Wordmark: "BUSABA" in Italiana 36px / 0.32em tracking, with tiny tag "BANGKOK" beneath in Outfit 10px / 0.4em tracking.
- Actions: `EN / TH` toggle, search, account, wishlist, cart (with rose badge "2").
- Mobile (≤ 768px): hide nav, show hamburger that opens a left drawer. Drawer is full-height, 320px wide, slides in from left, fade backdrop.

### 02 — Hero
- 2-column grid: copy (left, ~5/12) / image (right, ~7/12). Stacks on mobile.
- Eyebrow: "Spring / Summer 2026"
- H1: `Soft edges, quiet strength.` — "edges" and "strength" in Cormorant italic rose accent, line break between phrases.
- Subhead: "A wardrobe of considered staples — minimal silhouettes, modern tailoring, and the easy attitude of Bangkok afternoons. Made for women who dress for themselves."
- CTAs: primary "Shop the Collection →" (rose pill, ink text on rose? — see button spec below) + ghost "View Lookbook"
- Hero meta row (3 stats, separated by hairline rules): `120+ New pieces` · `Free Shipping over ฿1,500` · `Made in Thailand`
- Right side: full-bleed product image with:
  - Floating tag top-right: "New ✦ Featured" (small white pill, rose text)
  - Floating info card bottom-left: product name (Lin Sleeveless Top), price (`฿590 · in 4 colors`), 4 color swatches (`#ffffff #1a1418 #d8c3b1 #7a8a78`), "Quick view →" link.

### 03 — Ticker (between hero and categories)
- Thin horizontal marquee strip, rose tint background.
- Repeating: `BUSABA · Bangkok Modern · Made in Thailand · Since 2020 · Soft Edges · Quiet Strength` separated by small dot icons.

### 04 — Featured Categories (#shop)
- Section head: eyebrow `— EXPLORE`, H2 `Shop by <em>category</em>`, supporting paragraph + "View all →" seeall link.
- 5-column grid (3 on tablet, 2 on mobile) of category cards.
- Card: aspect-ratio ~3/4 product image, full bleed; label overlaid bottom-left in white serif (Italiana, 22–28px); subtle dark gradient at bottom for legibility; piece count (e.g. "24 pieces") small caps below name.
- Categories: Dresses, Tops, Bottoms, Outerwear, Accessories.

### 05 — New Arrivals (#new)
- Section head: eyebrow `— JUST IN`, H2 `New <em>arrivals</em>`, "Shop all →".
- 4-column product grid (3 / 2 on smaller screens).
- Product card:
  - Square / 4:5 image on `--rose-tint` or cream background, with hover scale.
  - Top-left corner: small badges (`NEW`, `BESTSELLER`, `LOW STOCK`) — rose pill or outlined.
  - Top-right: heart icon for wishlist.
  - On hover: "Quick add" / "Quick view" overlay slides up from bottom.
  - Below image: product name (Outfit 500), price (`฿xxx`), tiny color swatches row.
- ~8 products visible. Sample data lives in the HTML — copy verbatim.

### 06 — Editorial Feature
- Full-bleed split: large lifestyle image (left ~6/12) / copy block (right) on rose-tint or cream.
- Eyebrow `— THE EDIT`, H3 (Italiana 40–56px) headline like `An afternoon in Ekkamai.`, paragraph copy, "Read the story →" link.
- Padding inside copy block: 64–96px.

### 07 — Lookbook (#lookbook)
- Section head: eyebrow `— S/S 2026`, H2 `The <em>lookbook</em>`.
- Asymmetric mosaic grid of 4–6 lifestyle/editorial images of varying aspect ratios. CSS Grid with named areas, mobile collapses to vertical stack.
- Each tile a clickable link (would route to a lookbook page).

### 08 — Values / Why BUSABA
- Full-width band with cream → rose-tint vertical gradient or solid rose-tint.
- 4-column grid of value cards (icons in rose, label in Italiana, body in Outfit ink-soft):
  1. **Considered design** — "Drawn slowly, refined endlessly."
  2. **Made in Thailand** — "Sewn by partner ateliers in Bangkok and Lamphun."
  3. **Natural fibres** — "Linen, cotton, Tencel — never plastic."
  4. **Lifetime mending** — "Bring it back, we'll repair it."

### 09 — Instagram
- Section head: H2 `@busaba.bkk`, "Follow on Instagram →" link.
- 6-tile horizontal grid of square Instagram-style images.

### 10 — Newsletter
- Centered band, `bg: --ink`, cream text. ~120px vertical padding.
- Eyebrow: `— Letters from BUSABA`
- H2 (Italiana, cream): `Quiet notes. No noise.`
- Sub: "First looks, atelier stories, and the occasional poem. One letter a month."
- Form: rounded-pill email input + rose submit button inline.

### 11 — Footer
- 4-column grid:
  1. Wordmark + short brand tagline + social icons (IG, TikTok, FB, Pinterest).
  2. **Shop**: New In, Dresses, Tops, Bottoms, Outerwear, Accessories, Sale.
  3. **Help**: Shipping, Returns, Size Guide, Care, Contact.
  4. **Visit**: Ekkamai 12 flagship address, hours, "Get directions →"
- Bottom bar (separated by hairline): `© 2026 BUSABA Co. Ltd.` left, `Privacy · Terms · Cookies` right.

## Components Inventory

These are the discrete UI primitives the developer should build / reuse:

- `<AnnouncementBar items={[]} />` — looping marquee strip.
- `<Header />` — sticky nav with mobile drawer.
- `<MobileDrawer open onClose />` — left-slide drawer with backdrop.
- `<Button variant="primary | ghost | text" size>` — pill button, ink-on-rose primary, ghost = transparent + ink hairline border, text = underlined link style.
- `<Eyebrow>— LABEL</Eyebrow>` — small caps label with optional leading dash.
- `<SectionHead eyebrow title supporting cta />` — reused 6+ times.
- `<CategoryCard image label count href />`
- `<ProductCard image name price colors badges wishlist />`
- `<EditorialBlock image eyebrow title body cta layout="left | right" />`
- `<LookbookGrid tiles={[]} />` — asymmetric image grid.
- `<ValueTile icon title body />`
- `<NewsletterForm />` — inline email + submit.
- `<Footer />` — 4-column + bottom bar.
- `<Ticker items />` — horizontal marquee.
- `<Badge tone="new | bestseller | sale | lowstock">` — small pill on product cards.

## Interactions & Behavior

- **Sticky header** that stays at top on scroll.
- **Mobile menu**: hamburger toggles a left drawer. Esc + backdrop click closes.
- **Language toggle**: `EN / TH` is currently a label only. Wire it up to your i18n (Next.js `next-intl` or similar) — the brand needs Thai content parity.
- **Cart icon**: badge shows item count. Should open a side cart drawer (out of scope for this homepage but the icon must be ready).
- **Wishlist heart on product card**: toggles filled state, fires add/remove mutation.
- **Quick view / Quick add on hover**: overlay slides up from bottom of product image. On mobile, no hover — show a permanent small "Add" button bottom-right.
- **Category & product cards**: entire card is clickable. Image has `transform: scale(1.04)` on hover with `transition: 400ms ease`.
- **Newsletter submit**: validate email, show success state inline (replace form with "✓ You're in. First letter arrives Friday.").
- **Marquee tickers**: pure CSS — duplicate content twice, `@keyframes` translateX 0 → -50%, 30–40s linear infinite.
- **All hover transitions**: 200ms ease on color/border/bg/transform.

## State / Data

For a real implementation, the homepage needs these data sources:

- **Announcement messages** — CMS-driven array of strings.
- **Hero slot** — CMS: eyebrow, headline (with markup hooks for italic em), sub, image, primary CTA href, secondary CTA href, plus the "featured product" overlay (product reference).
- **Categories** — query 5 top-level categories with hero image + product count.
- **New arrivals** — product query: `sort: created_desc, limit: 8`, with badges, color swatches, wishlist state per user.
- **Editorial / lookbook** — CMS entries for the editorial feature block and lookbook tile set.
- **Instagram grid** — IG Basic Display API or a static curated set, refreshed weekly.
- **Newsletter** — POST to your ESP (Klaviyo / Mailchimp).

Per-user state to manage:
- Cart count (badge in header).
- Wishlist set (heart filled/unfilled on cards).
- Locale (EN/TH).

## Responsive Breakpoints

Implemented in the prototype (CSS in `design/index.html`):

- **≥ 1024px** — full desktop layout above.
- **≤ 1024px** — hero stacks; categories 3 cols; products 3 cols; section padding tightens.
- **≤ 768px** — hide primary nav, show hamburger; categories 2 cols; products 2 cols; hero copy 36px+ padding.
- **≤ 420px** — h1 36px, h2 30px, editorial h3 28px.

## Assets

`design/assets/` contains:

- `busaba-logo.jpg` — original brand mark (magenta square).
- `reference.jpg` — design reference image for layout intent.
- `products/` — all the product, lifestyle, and category imagery used in the prototype.

For production, replace these with the real CDN-hosted product images
(Shopify / Cloudinary / Imgix). Image filenames in the HTML map 1:1 to the
positions in the layout — search the HTML for `src="assets/products/...`
to see which image goes where.

## Files in This Bundle

- `README.md` — this document.
- `design/index.html` — the full HTML/CSS/JS prototype. **The source of truth for visual + interaction spec.**
- `design/assets/` — all imagery.

## Implementation Tips

1. **Start with the design tokens.** Drop the colors and font links into your
   theme/Tailwind config first so the rest cascades cleanly.
2. **Build the primitives before the page.** `Button`, `Eyebrow`, `SectionHead`,
   `ProductCard`, `CategoryCard` are reused everywhere; getting them right unlocks the rest.
3. **Don't lose the typography contrast.** The Italiana × Cormorant-italic-rose
   accent in headlines is the brand's signature — preserve the exact pattern.
4. **Keep it square / pill.** Most cards are square or hairline-bordered;
   buttons are pill. Resist the urge to add medium border-radius — the brand
   reads either flat-architectural or fully-rounded.
5. **Marquee tickers** are pure CSS — no JS library needed. Duplicate the content
   inside the track and translate -50%.
6. **Thai localization parity is required.** All copy in this doc should ship
   in both EN and TH. Coordinate with brand for translations; some headlines
   ("Soft edges, quiet strength") may need creative adaptation rather than literal translation.
