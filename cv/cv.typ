// A sample CV written in Typst.
//
//   typst compile cv/cv.typ      -> cv/cv.pdf
//   typst watch cv/cv.typ        -> recompiles on every save
//   nix build .#cv               -> result/cv.pdf

// ---------------------------------------------------------------------------
// Settings
// ---------------------------------------------------------------------------

#let name = "Jane Doe"
#let accent = rgb("#2f5d8a")
#let muted = luma(100)

#set document(title: name + " – Curriculum Vitae", author: name)
#set page(
  paper: "a4",
  margin: (x: 1.8cm, y: 1.6cm),
  footer: context align(right, text(size: 8pt, fill: muted, counter(page).display("1 / 1", both: true))),
)
#set text(font: "Libertinus Serif", size: 10.5pt, lang: "en")
#set par(justify: true)
#show link: set text(fill: accent)

// Section headings: small, uppercase, with a rule underneath.
#show heading.where(level: 1): it => {
  set text(size: 11pt, weight: "bold", fill: accent, tracking: 0.06em)
  set block(above: 1.5em, below: 0.8em)
  block(width: 100%, inset: (bottom: 0.3em), stroke: (bottom: 0.5pt + accent), upper(it.body))
}

// ---------------------------------------------------------------------------
// Building blocks
// ---------------------------------------------------------------------------

// One job, degree or project: title and place on the left, dates on the right,
// details below. Kept on one page.
#let entry(title: "", place: "", dates: "", body) = block(breakable: false, below: 1.1em)[
  #grid(
    columns: (1fr, auto),
    [*#title* #text(fill: muted)[· #place]],
    text(fill: muted, dates),
  )
  #body
]

// ---------------------------------------------------------------------------
// Content
// ---------------------------------------------------------------------------

#align(center)[
  #text(size: 24pt, weight: "bold", name) \
  #text(size: 12pt, fill: muted)[Software Engineer · Zurich, Switzerland] \
  #link("mailto:jane.doe@example.com")[jane.doe\@example.com] ·
  #link("https://github.com/janedoe")[github.com/janedoe] ·
  #link("https://janedoe.example.com")[janedoe.example.com]
]

= Profile

Software engineer with eight years of experience building reliable backend
systems and developer tooling. Enjoys reproducible builds, clear documentation
and small, well-tested changes. Looking for a team that values craftsmanship
and ownership.

= Experience

#entry(title: "Senior Software Engineer", place: "Acme AG, Zurich", dates: "2022 – today")[
  - Led the migration of 40 services to a declarative, Nix-based build, cutting CI times by 60 %.
  - Designed an internal deployment platform used by twelve teams.
  - Mentored four junior engineers; introduced a lightweight design-review process.
]

#entry(title: "Software Engineer", place: "Example GmbH, Bern", dates: "2018 – 2022")[
  - Built and operated a payment reconciliation service processing 2 M transactions a day.
  - Rewrote the reporting pipeline in Rust, reducing memory usage by a factor of five.
  - On-call rotation lead; wrote the runbooks still in use today.
]

#entry(title: "Software Engineering Intern", place: "Startup Inc., Lausanne", dates: "2017")[
  - Implemented the first version of the customer-facing REST API.
]

= Education

#entry(title: "MSc Computer Science", place: "ETH Zurich", dates: "2016 – 2018")[
  Thesis: _Incremental type checking for large monorepos_ (grade 5.75 / 6).
]

#entry(title: "BSc Computer Science", place: "University of Bern", dates: "2013 – 2016")[]

= Skills

#grid(
  columns: (auto, 1fr),
  column-gutter: 1.5em,
  row-gutter: 0.7em,
  [*Languages*], [Rust, Go, TypeScript, Python, Nix],
  [*Infrastructure*], [NixOS, Kubernetes, PostgreSQL, Terraform, GitHub Actions],
  [*Practices*], [Code review, testing strategy, incident response, technical writing],
  [*Spoken*], [German (native), English (fluent), French (intermediate)],
)

= Projects

#entry(title: "nix-wrapper-modules", place: "open source", dates: "2024 – today")[
  Composable NixOS modules for wrapping programs with their configuration.
]

#entry(title: "This CV", place: "Typst", dates: "2026")[
  Written in #link("https://typst.app")[Typst] and compiled to PDF by Nix.
]
