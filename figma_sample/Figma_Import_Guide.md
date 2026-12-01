# EduPulse LMS — Figma Design Kit Import Guide

**Author:** NdroidHub Studio  
**Support:** ndroidhub@tuta.io  
**Canonical URL:** https://ndroidhub.gumroad.com/l/edupulse-lms-mobile-desktop-react-tailwind-ui-kit  
**Live Preview:** https://ndroidhub.github.io/edupulse-lms-ui-kit/

---

## 1. Importing `design_tokens.json` into Figma

1. Open your Figma file and launch the **Tokens Studio for Figma** plugin (or use **Figma Variables**).
2. Click **Load / Import** and select `figma_design_kit/design_tokens.json`.
3. Enable both the `light` and `dark` token sets to switch any artboard or component between **Light Mode** (`#F5F6F8` / `#FFFFFF`) and **Dark Mode** (`#0B1120` / `#131C31`).
4. Export to **Figma Variables** using the plugin's *Export to Variables* button for native mode switching.

## 2. Importing the 50 Vector SVG Artboards (`390×844px`)

All 50 mobile screens (`001.svg` through `050.svg`) are stored in `figma_design_kit/artboards/` as clean, layered, editable vector SVGs:

1. Drag and drop `001.svg`–`050.svg` directly onto a Figma canvas (or use **File → Place Image**).
2. Each SVG imports as a `390×844` Frame with named vector layers (`background-mesh`, `header`, `bento-cards`, `pill-bars`, `bottom-nav`).
3. Ungroup (`Ctrl+Shift+G` / `Cmd+Shift+G`) to edit individual Bento cards, avatar stacks, circular gauges, or text layers.

## 3. Flutter Code Parity

Every token in `design_tokens.json` maps 1:1 to `lib/theme/app_tokens.dart` (`AppTokens.light` and `AppTokens.dark`).
