# UI/UX skills audit

Date: 2026-12-09  
Scope: skills already available to this agent and to the Kemet repo. No skills or packages were installed.

## Method

Skill files were read from the project (`.agents/skills/`) and from the agent skill catalog. [unslop](https://github.com/heydamir/unslop) was evaluated from its public README and `SKILL.md` (CC-BY-4.0, author Damir Sokolovsky). It was not cloned or installed.

## Existing skills discovered

### Project skills (relevant)

| Skill | Location | Version in file | What it actually does |
| --- | --- | --- | --- |
| ui-ux-pro-max | `.agents/skills/ui-ux-pro-max/` | Dataset notes Flutter 3.44.x, stack file dated 2026-08-13 | Searchable design guidance: styles, palettes, type, UX rules, and a **Flutter** stack (`data/stacks/flutter.csv`). Python search script, stdlib only. This is the skill that matches a Flutter UI audit and later implementation. |
| design-system | `.agents/skills/design-system/` | 1.0.0 | Three-layer tokens (primitive, semantic, component), spacing and type scales, component state tables. Examples are CSS variables. Useful as a token model, then translated into Dart `AppColors` / `ThemeData`. Its Tailwind and slide scripts are not used. |
| brand | `.agents/skills/brand/` | 1.0.0 | Voice, palette consistency, asset checks. Useful to keep copy and color decisions tied to Kemet. Node color-extract scripts are optional and were not run. |
| design | `.agents/skills/design/` | 2.1.0 | Router to brand, design-system, and ui-styling, plus logo, banners, and social images. Logo generation expects Gemini and is out of scope. |
| ui-styling | `.agents/skills/ui-styling/` | 1.0.0 | shadcn/ui, Radix, Tailwind, React layouts. **Not applicable** to this Flutter app. Using it would push a web component look onto mobile. |

Also present under `.agents/skills/` and not used for this UI program: `banner-design`, `slides`.

### Agent catalog skills (not installed into the repo, not selected)

Cursor-hosted skills for Vercel, Stripe, Firebase, Render, Supabase, Shopify, Postman, Figma, and React Doctor do not govern this Flutter client. Figma skills would matter only if a Figma file were the source of truth. None was provided. React Doctor reviews TSX, not Dart.

## Relevant skills and how they will be used

| Later phase | Skill | Use |
| --- | --- | --- |
| This audit and the transformation plan | ui-ux-pro-max | Flutter stack rules, hierarchy, touch targets, type, and anti-generic layout judgment. |
| Token and theme specification | design-system | Primitive → semantic → component layers, rewritten as Dart constants and `ThemeData`. |
| Copy and color discipline | brand | Arabic-first hiring voice. No new logo. Primary navy stays `#073B62`. |
| Screen implementation (only after a separate approval) | ui-ux-pro-max | Per-screen checks while editing Flutter widgets. |
| Not used | ui-styling, design logo/CIP | Wrong stack or out of scope. |

## Missing skills

Nothing essential is missing for a Flutter redesign inside this environment.

- There is no Flutter-native “anti-slop” skill in the repo. The gap is covered by the rules in `PREMIUM_UI_UX_TRANSFORMATION_PLAN.md`, not by another plugin.
- There is no device-screenshot skill wired to this Flutter app. This audit is code-based. Rendered Arabic and English passes are an acceptance check for a future implementation, not something a missing skill can invent.

## Evaluation of unslop

**Not selected. Not installed.**

What it is: a Claude Code / Codex / Antigravity skill that audits “AI-looking” UI and restyles it in ordered passes (spacing, color, icons, copy, type, layout, details, visuals, motion). It documents RTL and CJK exceptions. License: CC-BY-4.0.

Why it does not fit Kemet:

1. Its own skill text targets React, Tailwind, HTML, and CSS dashboards and landing pages. Kemet is Flutter (`material_ui`, Cubit, Cairo, named routes).
2. It can call paid image generators and build a Playwright/ffmpeg “story video.” Those side effects are irrelevant to a mobile hiring app and conflict with “no new dependencies.”
3. Installing it would duplicate `ui-ux-pro-max` and the explicit anti-slop rules already required by `prompt.md`.
4. Its best ideas are still adopted as written rules, with credit: quiet chrome, one color-bearing moment per screen, no purple gradients, no glow, no emoji labels, no tracked uppercase micro-labels, richness in content rather than in every card. RTL rules in unslop win over generic LTR habits when they differ. Kemet’s Arabic-first checks in the comprehensive audit follow that idea without copying the skill into the repo.

## Better alternatives

| Candidate | Design quality | Flutter fit | Maintenance | Decision |
| --- | --- | --- | --- | --- |
| ui-ux-pro-max (already in repo) | Broad UX and visual rules plus a Flutter stack file | Direct | Local data, no network | **Selected** |
| design-system (already in repo) | Strong token architecture | Indirect (CSS examples) | v1.0.0 | **Selected for tokens only** |
| brand (already in repo) | Identity consistency | Indirect | v1.0.0 | **Selected for voice and palette lock** |
| unslop | Strong anti-generic critique for the web | Poor | Active public repo, CC-BY-4.0 | **Rejected** |
| ui-styling / shadcn | High for React | None | v1.0.0 | **Rejected** |

No second anti-slop tool was installed. Official Flutter Material 3 guidance is the implementation reference when the selected skills disagree with the existing Kemet widgets.

## Newly installed skills

None. Installation was refused for this pass.

## Comparison rationale

The product is an existing Arabic-first Flutter app with a locked navy primary. The useful work is a token system, screen composition, and RTL behavior. A web restyle skill and a React component kit do not improve that work. The skills already in `.agents/skills/` are enough, with unslop’s principles written into the transformation plan so they survive without the plugin.
