resume
======

My resume, written in [Typst](https://typst.app) and published as a PDF to
https://cburmeister.github.io/resume/resume.pdf on every push to `master`.

## Usage

Install Typst, then build:

```bash
brew install typst
typst compile resume.typ        # writes resume.pdf
typst watch resume.typ          # rebuilds on every save
```

The published PDF has no email or phone number. To build a copy to send,
pass them as inputs; PDFs are ignored by git, so the copy stays local:

```bash
typst compile --input email=me@example.com --input phone="555 0100" \
  resume.typ resume-send.pdf
```

The font ships inside the `typst` binary, so the PDF looks the same on
every machine and in CI.
