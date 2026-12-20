// Build with `typst compile resume.typ`, or `typst watch resume.typ` to
// rebuild on save. Libertinus Serif ships inside the typst binary, so the
// PDF is the same on every machine.
//
// One column, and every heading line is plain inline text, so a résumé
// parser reads company, role, place and dates in order.

#let accent = rgb("#1f4e79")
#let muted = luma(85)

#set document(title: "Corey Burmeister", author: "Corey Burmeister")
// A copy with email or phone gets a second contact line; slightly smaller
// top and bottom margins keep it on one page. The public copy is unchanged.
#let with-contact = "email" in sys.inputs or "phone" in sys.inputs
#set page(paper: "us-letter", margin: (x: 0.75in, y: if with-contact { 0.35in } else { 0.45in }))
#set text(font: "Libertinus Serif", size: 10.5pt, lang: "en", hyphenate: false)
#set par(leading: 0.53em, spacing: 0.65em)
#set list(indent: 0.4em, body-indent: 0.5em, spacing: 0.42em)
#show link: set text(fill: accent)

#show heading.where(level: 2): it => block(
  width: 100%,
  above: 1.2em,
  below: 0.7em,
  inset: (bottom: 0.3em),
  stroke: (bottom: 0.6pt + accent),
  text(size: 10.5pt, weight: "semibold", fill: accent, upper(it.body)),
)

#let sep = [#h(0.9em)·#h(0.9em)]
#let title(t) = block(above: 0.6em, below: 0.4em, sticky: true, emph(t))
#let theme(t) = block(above: 0.55em, below: 0.35em, sticky: true, text(weight: "semibold", fill: accent, t))
#let company(..parts) = block(above: 0.8em, below: 0.35em, sticky: true,
  text(weight: "bold", parts.pos().join(sep)))
#let role(title, dates) = block(above: 0.85em, below: 0.5em, sticky: true)[
  #emph(title)#sep#dates
]

// Email and phone stay out of the public PDF. Pass them when you build a
// copy to send: typst compile --input email=... --input phone=... resume.typ
#let email = sys.inputs.at("email", default: none)
#let phone = sys.inputs.at("phone", default: none)
#let personal = (
  [Portland, OR],
  if email != none { link("mailto:" + email, email) },
  if phone != none { [#phone] },
).filter(c => c != none)
#let links = (
  link("https://coreyburmeister.com")[coreyburmeister.com],
  link("https://linkedin.com/in/cburmeister")[linkedin.com/in/cburmeister],
  link("https://github.com/cburmeister")[github.com/cburmeister],
)
// The public PDF fits on one contact line; a copy with email and phone
// gets a second line for the links.
#let contact-lines = if personal.len() == 1 {
  ((personal + links).join(sep),)
} else {
  (personal.join(sep), links.join(sep))
}

#align(center, stack(
  spacing: 0.7em,
  text(size: 24pt, weight: "semibold", tracking: 0.02em)[Corey Burmeister],
  ..contact-lines.map(l => text(size: 10pt, l)),
))

#v(0.5em)
Principal Architect at Discogs, the world's largest music database and a
global marketplace for physical music. Leads the decomposition of its 22-year-old
Python monolith into independent services, builds the platform they run on, and runs the decision process for \~50 engineers. The monolith's largest contributor
in 2013--2022, and still ships code.

== Experience

#company[Discogs][Portland, OR][Jan 2013 -- Present]

#block(above: 0.85em, below: 0.5em, sticky: true)[
  #emph[Principal Architect]#sep Dec 2025 -- Present \
  #emph[Technical Architect]#sep Jul 2023 -- Nov 2025 \
  #emph[Software Engineer, then Senior Software Engineer]#sep Jan 2013 -- Jun 2023
]

#theme[Decomposing the monolith]

- Led the monolith's decomposition into a federated graph that now serves 28
  domains from their own services.
- Wrote the strangler fig playbook extractions follow and ran it hands-on: each
  new service reads the monolith's tables, replicates them with change data
  capture, takes over writes, and finally retires the monolith's copy.
- Drained two of the monolith's busiest routes, release sales history and
  the cart count, onto new services, and moved the release page off a route
  behind two incidents, cutting its traffic by 90%.
- Kept production healthy through 13 years on call, routinely tracing
  regressions to their cause, such as a query that grew more than tenfold to
  a tenth of all monolith queries before a fix cut it by 80%.

#theme[Building the platform and standards]

- Built the shared libraries every GraphQL service runs on and the edge
  worker framework for Cloudflare, then cut median GraphQL response times by
  about 40% with a single library release.
- Replaced two competing service architectures with one standard,
  production-ready templates and rules that AI coding agents follow, so
  every new service starts the same way.
- Moved page composition to the Cloudflare edge so product teams release
  their part of a page independently, and cut backend requests on the
  marketplace search page by 75%.

- Turned ad hoc design docs into a company-wide design review and started
  its first architecture decision records. Reviews now catch costly mistakes before code is
  written, such as a change that would have
  delisted active sellers.

#theme[Earlier foundations]

- Replaced the legacy login system with an OAuth 2.0 and OpenID Connect
  identity service, migrating every user account and two-factor device with
  dual writes and a staged cutover before retiring the old system.
- Integrated PayPal and Adyen payments, built VAT collection and reporting,
  and delivered EU product-safety (GPSR) compliance for a marketplace that
  handled nearly 9 million orders in 2020.
- Built a recommendation engine from scratch: ALS matrix factorization over
  more than 1 billion collection, wantlist and rating interactions, embedding
  6.7 million releases in a Qdrant vector database.
- Built core systems from 2013 to 2019: a translation pipeline for 9 languages,
  transactional email, unpaid-order cancellation, Elasticsearch 6 marketplace
  search, and a forum rebuild that retired MongoDB.

#company[Blackline Consulting][Naperville, IL][Mar 2010 -- Dec 2012]

#title[Software Engineer]


#company[Innova Apps][St. Charles, IL][May 2008 -- Mar 2010]

#title[Software Engineer]


== Skills

*Architecture:* distributed systems, GraphQL Federation, event-driven
systems, change data capture (Debezium), strangler fig migration, edge composition (ESI), OAuth 2.0, OpenID Connect, C4 \
*Practice:* technical strategy, design review, RFC and ADR governance, cost
analysis \
*Languages:* Python (FastAPI, Ariadne, Flask, SQLAlchemy), TypeScript
(Astro, React), SQL \
*Data and ML:* Kafka, Kafka Connect, Avro, Apache Flink, MySQL,
Elasticsearch, Qdrant, pandas, NumPy, SciPy \
*Infrastructure:* AWS, Kubernetes, Docker, Argo CD, Terraform, Cloudflare
Workers, Datadog, GitHub Actions \
*AI tooling:* Claude Code, MCP servers, coding agents

== Education

#company[Northern Illinois University][DeKalb, IL][2012]

#title[Bachelor's degree, Computer Science]

#company[Elgin Community College][Elgin, IL][2009]

#title[Associate of Science]
