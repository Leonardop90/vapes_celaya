---
name: PXUL Design System
colors:
  surface: '#131313'
  surface-dim: '#131313'
  surface-bright: '#393939'
  surface-container-lowest: '#0e0e0e'
  surface-container-low: '#1c1b1b'
  surface-container: '#20201f'
  surface-container-high: '#2a2a2a'
  surface-container-highest: '#353535'
  on-surface: '#e5e2e1'
  on-surface-variant: '#cfc4c5'
  inverse-surface: '#e5e2e1'
  inverse-on-surface: '#313030'
  outline: '#988e90'
  outline-variant: '#4c4546'
  surface-tint: '#c6c6c6'
  primary: '#c6c6c6'
  on-primary: '#303030'
  primary-container: '#000000'
  on-primary-container: '#757575'
  inverse-primary: '#5e5e5e'
  secondary: '#c6c6c6'
  on-secondary: '#2f3131'
  secondary-container: '#484949'
  on-secondary-container: '#b8b8b8'
  tertiary: '#c6c6c7'
  on-tertiary: '#2f3131'
  tertiary-container: '#000000'
  on-tertiary-container: '#747576'
  error: '#ffb4ab'
  on-error: '#690005'
  error-container: '#93000a'
  on-error-container: '#ffdad6'
  primary-fixed: '#e2e2e2'
  primary-fixed-dim: '#c6c6c6'
  on-primary-fixed: '#1b1b1b'
  on-primary-fixed-variant: '#474747'
  secondary-fixed: '#e3e2e2'
  secondary-fixed-dim: '#c6c6c6'
  on-secondary-fixed: '#1a1c1c'
  on-secondary-fixed-variant: '#464747'
  tertiary-fixed: '#e2e2e2'
  tertiary-fixed-dim: '#c6c6c7'
  on-tertiary-fixed: '#1a1c1c'
  on-tertiary-fixed-variant: '#454747'
  background: '#131313'
  on-background: '#e5e2e1'
  surface-variant: '#353535'
typography:
  display-lg:
    fontFamily: Montserrat
    fontSize: 80px
    fontWeight: '700'
    lineHeight: 90px
    letterSpacing: -0.02em
  display-lg-mobile:
    fontFamily: Montserrat
    fontSize: 48px
    fontWeight: '700'
    lineHeight: 52px
    letterSpacing: -0.01em
  headline-xl:
    fontFamily: Montserrat
    fontSize: 40px
    fontWeight: '600'
    lineHeight: 48px
    letterSpacing: -0.01em
  headline-lg:
    fontFamily: Montserrat
    fontSize: 32px
    fontWeight: '600'
    lineHeight: 40px
  body-lg:
    fontFamily: Inter
    fontSize: 18px
    fontWeight: '400'
    lineHeight: 28px
  body-md:
    fontFamily: Inter
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  label-sm:
    fontFamily: Inter
    fontSize: 12px
    fontWeight: '600'
    lineHeight: 16px
    letterSpacing: 0.1em
rounded:
  sm: 0.125rem
  DEFAULT: 0.25rem
  md: 0.375rem
  lg: 0.5rem
  xl: 0.75rem
  full: 9999px
spacing:
  unit: 8px
  container-max: 1440px
  gutter: 24px
  margin-desktop: 80px
  margin-mobile: 20px
---

## Brand & Style

The brand identity centers on ultra-premium hardware aesthetics, targeting a discerning audience that values industrial design and technological precision. The visual direction is a fusion of **Minimalism** and **Glassmorphism**, leveraging the high-reflectivity of the reference hardware to create a digital environment that feels as expensive as the physical product.

The UI should evoke a sense of "technological luxury"—cool to the touch, precise, and sophisticated. Motion plays a critical role, with transitions mimicking the smooth draw of a premium device and the subtle shimmer of light across polished chrome.

- **Primary Style:** Minimalist structure with Glassmorphic overlays.
- **Tone:** Authoritative, silent, and refined.
- **Visual Cues:** High-contrast monochromaticity, metallic textures, and deep atmospheric depth.

## Colors

The palette is strictly monochromatic to emphasize the materiality of the chrome accents and product photography.

- **Deep Onyx (#000000):** The foundation. Used for backgrounds to provide infinite depth.
- **Chrome/Silver (#C0C0C0):** Used for interactive elements and highlights, mimicking the physical device casing.
- **Pure White (#FFFFFF):** Reserved for high-contrast typography and critical calls to action.
- **Glassmorphism:** Surfaces utilize a semi-transparent white tint with a high-density backdrop blur (30px+) to create a "frosted lens" effect over product imagery.

## Typography

This design system utilizes a high-contrast typographic hierarchy to mirror the precision of the hardware. **Montserrat** is used for headlines to provide a geometric, modern presence. **Inter** is utilized for body text and labels to ensure maximum legibility and a technical, systematic feel.

- **Display Text:** Should be used sparingly for product hero sections, often utilizing the chrome gradient.
- **Caps/Tracking:** All labels and small headers should be uppercase with increased letter spacing to enhance the "luxury brand" feel.
- **Weights:** Use "Bold" or "SemiBold" for headings and "Regular" for body text to maintain a clean, uncluttered interface.

## Layout & Spacing

The layout philosophy is a **fixed grid** with generous safe margins to give the content room to "breathe," emulating high-end fashion editorials.

- **Desktop:** 12-column grid, 1440px max-width, 80px side margins.
- **Tablet:** 8-column grid, 40px side margins.
- **Mobile:** 4-column grid, 20px side margins.
- **Rhythm:** Use an 8px base unit. Component padding should be "airy"—prioritize vertical space to emphasize a sense of calm and exclusivity.

## Elevation & Depth

Depth is achieved through **Tonal Layers** and **Backdrop Blurs** rather than traditional drop shadows.

1.  **Base Layer:** Solid #000000.
2.  **Mid Layer (Glass):** Used for navigation bars and secondary cards. Uses `backdrop-filter: blur(20px)` and a subtle 1px border of `rgba(255,255,255,0.1)`.
3.  **Top Layer (Chrome):** Used for primary buttons or active states. Features the chrome gradient and a very soft, diffused outer glow (`0px 10px 30px rgba(255,255,255,0.1)`) to simulate light reflecting off metal.

## Shapes

The shape language is **Soft (0.25rem)**, moving away from "bubbly" interfaces toward a sharper, more industrial look. This aligns with the machined edges of high-end vape hardware.

- **Buttons/Inputs:** 4px (0.25rem) corner radius.
- **Cards/Containers:** 8px (0.5rem) corner radius.
- **Product Wrappers:** Should use the sharpest radius (0px or 4px) to emphasize the structural integrity of the hardware imagery.

## Components

### Buttons
- **Primary:** Chrome gradient background, black text (Montserrat Bold). 4px radius.
- **Secondary:** Ghost style, 1px white border, white text. Transitions to a 10% white fill on hover.

### Cards
- **Product Cards:** Solid #1A1A1A background or Glassmorphic overlay when placed over lifestyle imagery. No visible shadow, only a 1px `glass_border`.
- **Navigation:** Top-mounted fixed bar with 30px backdrop blur and a bottom border of 1px `rgba(255,255,255,0.1)`.

### Input Fields
- Underlined or subtle 1px border. Dark background (#0A0A0A). Focus state should illuminate the border with the Chrome gradient.

### Chips/Status
- Used for "Limited Edition" or "In Stock" indicators. Pill-shaped (high roundedness), small uppercase Inter font, 1px silver border.

### Product Display
- High-resolution, isolated hardware renders. Utilize CSS `mix-blend-mode: screen` or `multiply` where applicable to integrate hardware images into the deep black background seamlessly.