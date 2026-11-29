---
name: react-bits
description: >-
  Activate this skill when designing or building animated React UI with React Bits (reactbits.dev),
  selecting copy-paste or shadcn/jsrepo CLI animated components, kinetic text animations, cursor/hover
  effects, WebGL/shader backgrounds, tactile micro-interactions, or configuring the @react-bits MCP
  registry.
---

# React Bits — Animated React Component & Design Reference Skill

Reference site: [reactbits.dev](https://reactbits.dev) · Plain-text index: [`llms.txt`](https://reactbits.dev/llms.txt) · Registry: `https://reactbits.dev/r/registry.json`

---

## Core Principle: Fetch Exact Registry Variants, Never Guess

React Bits is a copy-paste and CLI-installable library of **219 free animated React components** organized into **5 semantic categories**, each maintained in **4 code variants** (`JS-CSS`, `JS-TW`, `TS-CSS`, `TS-TW`).

- **Never fabricate component source code from memory.** Always fetch or install the exact component from `https://reactbits.dev/r/<Component>-<LANG>-<STYLE>.json`, via `shadcn`/`jsrepo` CLI, or through the configured `@react-bits` MCP server.
- **Match the project's real stack first**: inspect `tsconfig.json` (`TS` vs `JS`) and `package.json` / stylesheets (`TW` Tailwind vs `CSS` plain CSS) before choosing a variant.
- **Verify peer dependencies**: components declare only what they need (`gsap`, `@gsap/react`, `motion`, `three`, `ogl`). Check and install only the dependencies used by the selected component.

---

## Component Catalogue (5 Categories)

Use the kebab-case path on `reactbits.dev/<category>/<slug>` to preview, and PascalCase `<Component>` for CLI/registry names:

| Category | Count | Signature Patterns & Examples |
|---|---|---|
| **Text Animations** | 33 | Staggered/scroll typography & interactive type: `SplitText`, `BlurText`, `CircularText`, `CountUp`, `CurvedLoop`, `DecryptedText`, `DepthText`, `FallingText`, `GlitchText`, `GradientText`, `RotatingText`, `ScrambledText`, `ScrollFloat`, `ScrollReveal`, `ScrollVelocity`, `ShinyText`, `Shuffle`, `SplitFlapText`, `TextPressure`, `TextType`, `TrueFocus`, `VariableProximity`, `ASCIIText`, `WarpText` |
| **Animations** | 39 | Scroll wrappers, cursor physics & surface shaders: `AnimatedContent`, `FadeContent`, `BlobCursor`, `ClickSpark`, `Crosshair`, `TargetCursor`, `SplashCursor`, `GhostCursor`, `GlowCursor`, `Ribbons`, `ElectricBorder`, `GlareHover`, `GradualBlur`, `ImageTrail`, `LaserFlow`, `LogoLoop`, `Magnet`, `MetaBalls`, `MetallicPaint`, `Noise`, `PixelTransition`, `ScrollExpand`, `StarBorder`, `StickerPeel` |
| **Components** | 48 | Interactive UI, 3D cards, galleries & navs: `AccordionGallery`, `AnimatedList`, `BorderGlow`, `BounceCards`, `BubbleMenu`, `CardNav`, `CardSwap`, `Carousel`, `ChromaGrid`, `CircularCarousel`, `CircularGallery`, `Counter`, `DepthCarousel`, `Dock`, `DomeGallery`, `ElasticSlider`, `FlowingMenu`, `FluidGlass`, `Folder`, `GlassIcons`, `GlassSurface`, `GooeyNav`, `HoloCard`, `InfiniteMenu`, `Lanyard`, `MagicBento`, `Masonry`, `ModelViewer`, `PillNav`, `PixelCard`, `ProfileCard`, `ReflectiveCard`, `ScrollStack`, `SpotlightCard`, `Stack`, `StaggeredMenu`, `Stepper`, `TiltedCard` |
| **Micro** | 34 | Tactile UI controls & AI/agent states: `BellToggle`, `CallChip`, `CodeSlots`, `CometDial`, `FlipCard`, `FuseButton`, `GlideSelect`, `HoldButton`, `JellyRadio`, `LatticeLoader`, `PeekRating`, `PromptBar`, `PulseHeart`, `RubberSegment`, `ScrubField`, `SlideCommit`, `SlingButton`, `SloshGauge`, `SpringCheck`, `SquishSwitch`, `StatusMark`, `SwipeRow`, `SwipeToast`, `ThoughtLine`, `VoicePill`, `WarmTooltip` |
| **Backgrounds** | 65 | WebGL / OGL / Three.js / Canvas scenes: `Aurora`, `SoftAurora`, `DarkVeil`, `Silk`, `Plasma`, `PlasmaWave`, `GradientWaves`, `GradientBlinds`, `Grainient`, `Iridescence`, `LiquidEther`, `LiquidChrome`, `Dither`, `DotGrid`, `DotField`, `FaultyTerminal`, `Galaxy`, `Hyperspeed`, `LightRays`, `LightPillar`, `Orb`, `Particles`, `PixelBlast`, `Prism`, `PrismaticBurst`, `RippleGrid`, `Threads`, `Waves`, `Balatro`, `Ballpit` |

### Companion Free Browser Tools (`reactbits.dev/tools/*`)
- **Background Studio** (`/tools/background-studio`): tune animated backgrounds live and export code, 4K image, or looping video.
- **Center Stage** (`/tools/center-stage`): frame app screenshots/recordings on 3D devices.
- **Shape Magic** (`/tools/shape-magic`): style 3D logo marks and export SVG, PNG, favicons, video, or React.
- **Texture Lab** (`/tools/texture-lab`): stack styles and effects onto images/video.
- **Sound Lab** (`/tools/sound-lab`): tune subtle UI interaction sounds (WAV/MP3/OGG or CLI install).

---

## Installation & Copy-Paste Workflows

### 1. CLI Installation (4 Variant Suffixes: `JS-CSS`, `JS-TW`, `TS-CSS`, `TS-TW`)
```bash
# shadcn CLI (alias @react-bits or full registry URL)
npx shadcn@latest add @react-bits/SplitText-TS-TW
npx shadcn@latest add https://reactbits.dev/r/SplitText-TS-TW

# jsrepo CLI
npx jsrepo@latest add https://reactbits.dev/r/SplitText-TS-TW
```

### 2. MCP Integration (`reactbits.dev/get-started/mcp`)
Add the `@react-bits` registry to `components.json`:
```json
{
  "registries": {
    "@react-bits": "https://reactbits.dev/r/{name}.json"
  }
}
```
Connect the shadcn MCP server for the user's client:
- **Claude Code**: `npx shadcn@latest mcp init --client claude`
- **Cursor**: `npx shadcn@latest mcp init --client cursor`
- **VS Code**: `npx shadcn@latest mcp init --client vscode`
- **Antigravity** (`.agents/mcp_config.json` / `~/.gemini/config/mcp_config.json`): `{"mcpServers": {"shadcn": {"command": "npx", "args": ["shadcn@latest", "mcp"]}}}`
- **Codex** (`~/.codex/config.toml`): `[mcp_servers.shadcn]` with `command = "npx"` and `args = ["shadcn@latest", "mcp"]`

### 3. Manual / Direct Registry Inspection
Fetch `https://reactbits.dev/llms.txt` to discover slugs and `https://reactbits.dev/r/<Component>-<LANG>-<STYLE>.json` for exact source and dependencies, or use the site's `Copy for AI` / `Code` tab.

---

## Framework Ports, License & Pro Boundary

- **Non-React projects**: Recommend official ports rather than rewriting shaders blindly: [Vue Bits](https://vue-bits.dev/), [Svelte Bits](https://sveltebits.xyz/), or [Solid Bits](https://solid-bits.dev/).
- **License (Free Library)**: MIT + Commons Clause — free for personal and commercial websites/apps, but do not resell, sublicense, or redistribute components standalone or in competing component bundles.
- **React Bits Pro (`pro.reactbits.dev`)**: Separate license-gated registry (`@reactbits-starter`, `@reactbits-pro`) for full page blocks, app UI screens, templates, and Agent Kit skills. Never invent Pro item names or suggest paid Pro CLI commands unless the user explicitly has a license.

---

## Design Restraint, Performance & Accessibility (`policies/frontend.md`)

1. **Curate, Don't Clutter**: Pick at most 1–2 focal effects per viewport (for example, one subtle `Aurora` or `LightRays` hero backdrop + one `SplitText` or `BlurText` headline + lightweight `SpotlightCard` grid). Avoid stacking multiple full-screen WebGL canvases or competing cursor effects on one page.
2. **Mandatory Reduced Motion**: Wrap motion primitives and canvas/WebGL loops with `@media (prefers-reduced-motion: reduce)` or `useReducedMotion()`, rendering crisp static copy and a calm fallback background when reduced motion is enabled.
3. **Non-Blocking Decorative Layers**: Background canvases and cursor trails (`BlobCursor`, `SplashCursor`, `TargetCursor`, etc.) must use `pointer-events: none` and `aria-hidden="true"` so they never block clicks, text selection, or keyboard focus.
4. **Legible Contrast & Semantics**: Add dark/light scrims behind hero text over animated shaders to maintain WCAG AA contrast (4.5:1 body, 3:1 large text), keep native `<button>`/`<a>` elements for navigation (`PillNav`, `StaggeredMenu`, `Dock`), and preserve visible `:focus-visible` outlines.
