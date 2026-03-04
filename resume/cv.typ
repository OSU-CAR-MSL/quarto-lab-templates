// Standalone CV — compile with: typst compile cv.typ
// For website integration, see the website/ template instead.

// Page setup
#set page(margin: (x: 0.5in, y: 0.5in), paper: "us-letter")
#set text(size: 10.5pt)
#set par(justify: true)

// Color theme — change to match your site branding
#let accent = rgb("#bb0000")
#let link-color = rgb("#333333")

// Make all links use link-color
#show link: set text(fill: link-color)

// --- Header ---
#align(center)[
  #text(size: 20pt, weight: "bold")[Your Name] \
  #v(2pt)
  #text(size: 10pt)[
    ✉ #link("mailto:you@university.edu")[you\@university.edu]
    · 📍 City, State
    · 🌐 #link("https://yourusername.github.io")[yourusername.github.io]
  ]
  #text(size: 10pt)[
    💻 #link("https://github.com/yourusername")[GitHub]
    · 💼 #link("https://linkedin.com/in/yourname")[LinkedIn]
  ]
]
#v(4pt)

// --- Helpers ---

// Section heading with colored rule
#let section(title) = {
  v(4pt)
  text(size: 12pt, weight: "bold", fill: accent)[#upper(title)]
  v(-3pt)
  line(length: 100%, stroke: 0.5pt + accent)
  v(2pt)
}

// Entry: title on left, date on right, optional organization below
#let entry(title, org, date) = {
  grid(
    columns: (1fr, auto),
    column-gutter: 8pt,
    text(weight: "bold", size: 10.5pt)[#title],
    text(style: "italic", size: 10pt)[#date],
  )
  if org != none {
    text(style: "italic", size: 10pt)[#org]
  }
  v(1pt)
}

// --- Content ---

#section("Education")

#entry("Ph.D. in Your Field", "Your University", "2022 – Present")
#entry("B.S. in Your Field", "Your University", "2018 – 2022")

#section("Experience")

#entry("Graduate Research Assistant", "Your Lab · Your University", "2022 – Present")
#list(
  indent: 8pt,
  body-indent: 3pt,
  [Description of your primary research contribution.],
  [Another key accomplishment or responsibility.],
)

#entry("Software Engineering Intern", "Company · City, ST", "Summer 2021")
#list(
  indent: 8pt,
  body-indent: 3pt,
  [Built a data pipeline processing 1M+ records daily using Python and SQL.],
)

#section("Publications")

#list(
  indent: 8pt,
  body-indent: 3pt,
  [*Your Name*, Co-Author (2025) "Paper Title" _Conference or Journal Name_.],
)

#section("Projects")

#entry("Project Name", none, "2024 – Present")
Brief description of the project, its purpose, and your role.

#section("Skills")

#grid(
  columns: (auto, 1fr),
  column-gutter: 10pt,
  row-gutter: 3pt,
  text(weight: "bold", size: 10pt)[ML/DL:],
  [PyTorch, scikit-learn, Weights & Biases],
  text(weight: "bold", size: 10pt)[Data:],
  [SQL, Pandas, NumPy, DuckDB],
  text(weight: "bold", size: 10pt)[Languages:],
  [Python, Java, SQL, MATLAB],
  text(weight: "bold", size: 10pt)[Tools:],
  [Git, Linux, SLURM, Docker],
)
