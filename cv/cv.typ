// A sample CV written in Typst, following common Swiss conventions:
// personal details up front (with optional photo), reverse-chronological
// entries with month-precise dates in a left-hand column, language levels on
// the CEFR scale (A1–C2), and references "available on request".
//
//   typst compile cv/cv.typ      -> cv/cv.pdf
//   typst watch cv/cv.typ        -> recompiles on every save
//   nix build .#cv               -> result/cv.pdf

// ---------------------------------------------------------------------------
// Settings
// ---------------------------------------------------------------------------

#let name = "Jane Doe"
#let headline = "Senior Software Engineer"
// Swiss CVs usually carry a professional portrait, top right.
// photo.svg is a placeholder: put a real photo (3:4) next to this file and
// point to it instead, e.g. `image("photo.jpg")`, or set `none` to drop it.
#let photo = image("photo.svg", width: 100%, height: 100%, fit: "cover")

#let accent = rgb("#2f5d8a")
#let muted = luma(100)
#let date-width = 3.2cm

#set document(title: name + " – Curriculum Vitae", author: name)
#set page(
  paper: "a4",
  margin: (x: 2cm, y: 1.8cm),
  footer: context {
    set text(size: 8pt, fill: muted)
    grid(
      columns: (1fr, auto),
      [#name · Curriculum Vitae],
      counter(page).display("1 / 1", both: true),
    )
  },
)
#set text(font: "Libertinus Serif", size: 10.5pt, lang: "en", region: "gb")
#set par(justify: true)
#show link: set text(fill: accent)

// Section headings: small, uppercase, with a rule underneath.
#show heading.where(level: 1): it => {
  set text(size: 11pt, weight: "bold", fill: accent, tracking: 0.06em)
  set block(above: 1.4em, below: 0.8em)
  block(width: 100%, inset: (bottom: 0.3em), stroke: (bottom: 0.5pt + accent), upper(it.body))
}

// ---------------------------------------------------------------------------
// Building blocks
// ---------------------------------------------------------------------------

// A two-column row: a narrow label (usually dates) on the left, content on
// the right. Kept on one page.
#let row(label, body) = block(breakable: false, below: 0.9em, grid(
  columns: (date-width, 1fr),
  column-gutter: 1em,
  text(fill: muted, label),
  body,
))

// One job, degree or course: dates on the left; title, place and details on
// the right.
#let entry(dates: "", title: "", place: "", body) = row(dates)[
  *#title* \
  #text(fill: muted, place)
  #if body != [] { block(above: 0.5em, body) }
]

// ---------------------------------------------------------------------------
// Content
// ---------------------------------------------------------------------------

#grid(
  columns: (1fr, auto),
  column-gutter: 1.5em,
  align: (left + bottom, right + top),
  [
    #text(size: 24pt, weight: "bold", name) \
    #text(size: 12pt, fill: muted, headline)
  ],
  if photo != none { box(width: 3cm, height: 4cm, clip: true, radius: 2pt, photo) },
)

= Personal details

#grid(
  columns: (date-width, 1fr),
  column-gutter: 1em,
  row-gutter: 0.6em,
  text(fill: muted)[Address], [Musterstrasse 12, 8004 Zürich],
  text(fill: muted)[Phone], [+41 79 123 45 67],
  text(fill: muted)[Email], link("mailto:jane.doe@example.com")[jane.doe\@example.com],
  text(fill: muted)[Date of birth], [14.03.1992],
  text(fill: muted)[Nationality], [Swiss],
  // Non-Swiss applicants usually add their work permit here, e.g. "Permit B".
  text(fill: muted)[Online], [
    #link("https://github.com/janedoe")[github.com/janedoe] ·
    #link("https://www.linkedin.com/in/janedoe")[linkedin.com/in/janedoe]
  ],
)

= Profile

Software engineer with eight years of experience building reliable backend
systems and developer tooling. Enjoys reproducible builds, clear documentation
and small, well-tested changes. Looking for a team that values craftsmanship
and ownership.

= Professional experience

#entry(dates: "04.2022 – today", title: "Senior Software Engineer", place: "Acme AG, Zürich")[
  - Led the migration of 40 services to a declarative, Nix-based build, cutting CI times by 60 %.
  - Designed an internal deployment platform used by twelve teams.
  - Mentored four junior engineers; introduced a lightweight design-review process.
]

#entry(dates: "09.2018 – 03.2022", title: "Software Engineer", place: "Example GmbH, Bern")[
  - Built and operated a payment reconciliation service processing 2 M transactions a day.
  - Rewrote the reporting pipeline in Rust, reducing memory usage by a factor of five.
  - On-call rotation lead; wrote the runbooks still in use today.
]

#entry(dates: "07.2017 – 09.2017", title: "Software Engineering Intern", place: "Startup SA, Lausanne")[
  - Implemented the first version of the customer-facing REST API.
]

= Education

#entry(dates: "09.2016 – 08.2018", title: "MSc ETH in Computer Science", place: "ETH Zürich")[
  Master's thesis: _Incremental type checking for large monorepos_ (grade 5.75 / 6).
]

#entry(dates: "09.2013 – 08.2016", title: "BSc in Computer Science", place: "University of Bern")[]

#entry(dates: "08.2009 – 06.2013", title: "Matura (Swiss baccalaureate)", place: "Gymnasium Kirchenfeld, Bern")[
  Focus: physics and applications of mathematics.
]

= Further training

#entry(dates: "2024", title: "Certified Kubernetes Administrator (CKA)", place: "Cloud Native Computing Foundation")[]

#entry(dates: "2021", title: "CAS Information Security", place: "Bern University of Applied Sciences")[]

= Languages

#row[German][Native language]
#row[English][Fluent, C1 (Cambridge Advanced Certificate)]
#row[French][Intermediate, B1]

= IT skills

#row[Languages][Rust, Go, TypeScript, Python, Nix]
#row[Infrastructure][NixOS, Kubernetes, PostgreSQL, Terraform, GitHub Actions]
#row[Practices][Code review, testing strategy, incident response, technical writing]

= Interests

#row[Open source][Maintainer of #link("https://github.com/janedoe/nix-wrapper-modules")[nix-wrapper-modules],
  composable NixOS modules for wrapping programs with their configuration.]
#row[Leisure][Ski touring, hiking, choir singing]

= References

Available on request.
