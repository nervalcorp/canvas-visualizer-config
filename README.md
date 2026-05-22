# Canvas Print Visualizer & Calculator

A production-grade canvas print layout calculator and visual spec tool built for wide-format print shops running HP Latex 630 W printers on 63" rolls.

![Status](https://img.shields.io/badge/status-active-brightgreen) ![Version](https://img.shields.io/badge/version-1.0.0-blue) ![License](https://img.shields.io/badge/license-proprietary-red)

---

## Overview

This tool helps production teams, sales staff, and designers:

- **Calculate** stretch bleed, wrap zones, and total print dimensions for canvas prints
- **Visualize** roll layouts (1-up through 4-up) with accurate proportional rendering
- **Auto-rotate** artwork for optimal roll efficiency
- **Support** both 5/8" and 1-1/8" stretcher bars with floater frame calculations
- **Generate** PDF spec sheets with inline SVG diagrams for client approval and production reference

### Stretcher Bar Support

| Bar | Depth | Wrap | Floater Frame | 
|-----|-------|------|---------------|
| 5/8" | 0.625" | 1.125" | ✅ Available |
| 1-1/8" | 1.125" | 1.0" | ❌ Not compatible |

### Stretch Bleed Types

| Type | Bleed/Side | Use Case |
|------|-----------|----------|
| **SB1** (Recommended) | 2.5" | Assembly-optimized — easier stretching, stronger grip, cleaner corners |
| **SB2** (Minimum) | 2.0" | Space-tight layouts — use only when needed for multi-up efficiency |

---

## Features

### 🖨️ Roll Layout Visualizer
- Accurate proportional rendering within 62" safe print area
- 1-up through 4-up layout detection (pieces flush side-by-side — no wasted gap)
- Zoom slider (0.5× to 4×) with click-and-drag panning
- Zone labels (BLEED, WRAP, DEPTH) appear when zoomed in
- Dimension callouts for print size, canvas size, and total roll usage

### 🖼️ Canvas 3D Preview
- Isometric view of finished stretched canvas
- Floater frame rendering when active (5/8" only)
- Dimension callouts for width, height, and depth

### 📐 Cross-Section View
- Symmetrical bleed breakdown: BLEED → WRAP → DEPTH → CANVAS → mirrored
- Per-side and total-both-sides calculations

### 🔄 Auto-Rotation
- Automatically checks both orientations (W×H and H×W)
- Picks whichever yields more ups or more pieces per roll
- Clear "↻ rotated" indicator when active

### 🖼️ Floater Frame (5/8" only)
- Input is the **overall/ordered size** (what the client sees)
- Canvas shrinks by 0.375" per side (floater overlap)
- Smaller canvas = smaller print = better roll efficiency
- All bleed/wrap/depth calculated on the actual canvas size

### 📄 PDF Export
- Full visual spec sheet with inline SVG diagrams (Roll Layout, Canvas Preview, Cross-Section)
- Auto-generated reminders and production notes
- Size warnings and optimization suggestions
- Quick reference table for max widths
- Print-ready on letter-size paper

---

## Configurable Rules

All production rules are centralized in a single `CFG` object at the top of the script — ready for backend integration:

```javascript
const CFG = {
  ROLL_W: 62,      // safe printable width (inches)
  ROLL_L: 150,     // roll length (feet)
  MIN_SIZE: 6,     // minimum canvas dimension after assembly
  MAX_SIZE: 80,    // absolute maximum canvas dimension
  IDEAL_MAX: 75,   // ideal max — warn above this
  WARN_MAX: 70,    // soft warning threshold
  MAX_UPS: 4,      // max pieces side-by-side
};
```

### Size Validation
- **Below 6"** → Red error (below minimum)
- **Above 70"** → Amber soft warning
- **Above 75"** → Amber warning (exceeds ideal max)
- **Above 80"** → Red error (exceeds absolute max)

---

## Usage

### Standalone
Open `index.html` directly in any modern browser. No build step, no dependencies, no server required.

### Embed in a Website
Drop the entire file into an `<iframe>`:
```html
<iframe src="canvas-print-visualizer.html" width="100%" height="900" frameborder="0"></iframe>
```

Or extract the `<style>`, `<body>` content, and `<script>` into your page — all class names are scoped to avoid conflicts.

### Responsive Breakpoints
| Breakpoint | Behavior |
|-----------|----------|
| > 1024px | Full two-column layout (300px controls + visualizer) |
| 768–1024px | Narrower controls (280px) |
| < 768px | Single column, full-width viewport |
| < 480px | Compact header, smaller tabs |

---

## File Structure

```
canvas-visualizer-config/
├── index.html          # Complete standalone app (HTML + CSS + JS)
├── README.md           # This file
└── .gitignore          # Standard ignores
```

---

## Tech Stack

- **HTML5** + **CSS3** (custom properties, grid, responsive)
- **Vanilla JavaScript** (zero dependencies)
- **SVG** (inline generated — roll layouts, canvas preview, cross-sections)
- **Google Fonts** (JetBrains Mono via CDN)

---

## Printer Reference

| Spec | Value |
|------|-------|
| Printer | HP Latex 630 W |
| Physical roll width | ~63"+ |
| Safe printable area | **62" max** |
| Roll length | ~150 ft |
| Production rule | Never design past 62" |

---

## Author

**John L.** — [Nerval Corp](https://github.com/nervalcorp)

---

## License

Proprietary — Nerval Corp. Internal use only.
