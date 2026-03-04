# Quarto Lab Templates

Starter templates for common academic projects in the [CAR Mobility Systems Lab](https://osu-car-msl.github.io/lab-setup-guide/).

| Template | Description | Quick Start |
|----------|-------------|-------------|
| `website/` | Quarto academic website + Typst CV | `cd website && quarto preview` |
| `resume/` | Standalone Typst resume | `cd resume && typst compile cv.typ` |
| `presentation/` | Quarto RevealJS slide deck | `cd presentation && quarto render slides.qmd` |

## Website

A personal academic site deployed to GitHub Pages with a home page, blog, research listing, and CV.

**What to customize:**

- `_quarto.yml` — your name, site URL, navbar links, footer
- `index.qmd` — bio, photo, research interests
- `cv.qmd` / `cv.typ` — your CV content
- `images/profile.jpg` — your profile photo (square, 400x400+)

**Prerequisites:** [Quarto CLI](https://quarto.org/docs/get-started/), Git

**Deployment:** Push to a repo named `YOURUSERNAME.github.io` with GitHub Pages source set to "GitHub Actions". The included workflow (`.github/workflows/publish.yml`) handles the rest.

For a full walkthrough, see the [Personal Website assignment](https://osu-car-msl.github.io/lab-setup-guide/assignments/personal-website/).

## Resume

A standalone Typst CV that compiles to a professionally typeset PDF. Same template as `website/cv.typ` but independent — no Quarto site required.

**What to customize:**

- Header (name, email, links)
- Content sections (education, experience, publications, skills)
- Color theme (`accent` and `link-color` variables)

**Prerequisites:** [Typst CLI](https://github.com/typst/typst/releases)

**Compile:** `typst compile cv.typ`

For a detailed guide, see the [Typst CV Guide](https://osu-car-msl.github.io/lab-setup-guide/assignments/typst-cv-guide/).

## Presentation

A Quarto RevealJS slide deck with defensive settings for reliable rendering (especially Mermaid diagrams).

**What to customize:**

- `slides.qmd` — your slide content
- `_quarto.yml` — footer text
- `custom.scss` — heading/link colors to match your branding
- `images/` — any images referenced in slides

**Prerequisites:** [Quarto CLI](https://quarto.org/docs/get-started/)

**Build:** `quarto render slides.qmd` — output goes to `_output/`

**Key settings** (already configured):

- `auto-stretch: false` — prevents image crushing
- `mermaid-format: png` — pre-renders diagrams, avoids SVG sizing bugs
- `1600x900` — 16:9, readable at typical projection distance

For presentation conventions and tips, see the [Presentations page](https://osu-car-msl.github.io/lab-setup-guide/resources/presentations/).

## License

MIT
