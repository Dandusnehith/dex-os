# Image Assets

This directory contains static image assets for the DEX OS website.

## Required Assets

### Favicons (need to be generated from `favicon.svg`)
- `favicon-16.png` (16×16)
- `favicon-32.png` (32×32)
- `favicon-48.png` (48×48)
- `apple-touch-icon.png` (180×180)
- `favicon.ico` (multi-resolution ICO)

### OG Image
- `og-image.png` (1200×630) - generated from `og-image.svg`

### Screenshots (placeholders)
- `dex-files-main.png` (1280×800)
- `dex-terminal-main.png` (1280×800)
- `dex-settings-main.png` (1280×800)
- `dex-store-main.png` (1280×800)

## Generation Commands

```bash
# Generate favicons from SVG (requires ImageMagick)
convert favicon.svg -resize 16x16 favicon-16.png
convert favicon.svg -resize 32x32 favicon-32.png
convert favicon.svg -resize 48x48 favicon-48.png
convert favicon.svg -resize 180x180 apple-touch-icon.png

# Create ICO (requires ImageMagick)
convert favicon-16.png favicon-32.png favicon-48.png favicon.ico

# Generate OG image PNG (requires ImageMagick or headless browser)
convert og-image.svg -resize 1200x630 og-image.png

# Or use a headless browser for better SVG rendering
# npx playwright screenshot --device "Desktop" og-image.svg og-image.png
```