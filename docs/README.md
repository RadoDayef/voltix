# Voltix Documentation

**Editable Word document:** [Voltix-Graduation-Project-Documentation.docx](Voltix-Graduation-Project-Documentation.docx)

**PDF:** [Voltix-Graduation-Project-Documentation.pdf](Voltix-Graduation-Project-Documentation.pdf)

**Markdown source:** [voltix-documentation.md](voltix-documentation.md)

Graduation project documentation for **Applied Topics in Engineering Mathematics**.
It covers:

- what the application does and how to use it,
- the Gamma and Beta functions,
- the Bayesian model behind Reality Check,
- the Gamma distribution behind Deadline Check,
- the numerical methods used in the code,
- the software architecture, validation, limitations and future work.

## Reading and editing the document

The **Word file** is the editable version. It uses native Word equations, styled
headings, page breaks, a linked contents page, shaded code blocks and formatted
tables. Change the text directly in Word; equations remain editable.

The **PDF** is a fixed-layout copy for submission or printing.

The Markdown source is kept for version control. GitHub, VS Code and most modern
editors render its LaTeX formulas inline.

Suggested entry points:

| If you want to… | Read |
|---|---|
| Understand the product | Chapters 1–2 |
| Study the mathematics | Chapters 3–5 |
| Understand the algorithms | Chapter 6 |
| Review the code design | Chapter 7 |
| Prepare a presentation | Chapters 1, 4, 5 and 8 |

## Rebuilding the outputs

The checked-in PDF was generated from the Markdown source with KaTeX (formula
typesetting) and headless Chrome (print to PDF). The source stays in the repo so
the document can be edited and rebuilt.

The Word file is generated with Pandoc, which converts the formulas to native
Word equations:

```bash
pandoc voltix-documentation.md \
  -f markdown+tex_math_dollars \
  -t docx \
  -o Voltix-Graduation-Project-Documentation.docx
```

For the PDF through Pandoc and LaTeX:

```bash
pandoc voltix-documentation.md \
  --pdf-engine=xelatex \
  --toc \
  -o Voltix-Graduation-Project-Documentation.pdf
```

Pandoc and a LaTeX engine are not part of this repository; install them first.

## Source of truth

The formulas in the document mirror the implementation under `lib/features/`:

- `math_lab/data/math_lab_repo.dart` — Γ, B and their series/approximations
- `reality_check/data/reality_check_repo.dart` — Beta PDF, Monte Carlo comparison
- `reality_check/data/models/product.dart` — posterior estimate and interval
- `deadline_check/data/deadline_check_repo.dart` — Gamma PDF, CDF and quantiles
- `core/shared/widgets/curve_chart_widget.dart` — shared curve rendering

If the implementation changes, update the corresponding section of the document.
