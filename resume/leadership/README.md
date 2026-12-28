# Leadership résumé

A separate executive/technical leadership version of Joseph Sheedy's résumé,
focused on people, strategy, operational outcomes and scientific judgment.
The original technical résumé in the parent directory is unchanged.

- [View the résumé](index.html)
- [Download the PDF](joseph-sheedy-leadership-resume.pdf)

Edit `index.html` (one self-contained HTML file, with print and mobile screen
styles). Regenerate the PDF from anywhere:

```bash
./resume/leadership/build.sh
```

The checked-in PDF was rendered with WeasyPrint 68.0 (requires Pango and
Fontconfig; see its [installation guide](https://doc.courtbouillon.org/weasyprint/stable/first_steps.html)).
Install it with:

```bash
python3 -m pip install weasyprint==68.0
```

The script also supports Chrome or Chromium when WeasyPrint is unavailable;
set `CHROME_BIN` to force a particular browser. Alternatively, open the HTML
in a browser and print to PDF using US Letter paper, with browser headers and
footers disabled.

The PDF uses standard section headings, a single column, ordinary text in
reading order, visible contact information, no graphics or tables, and
complete role titles. This follows the formatting guidance of
[Greenhouse](https://support.greenhouse.io/hc/en-us/articles/200989175-Unsuccessful-resume-parse)
and [Lever](https://help.lever.co/s/article/Understanding-Resume-Parsing);
no format guarantees correct parsing by every ATS.

After editing, check that the PDF remains two readable US Letter pages and that
`pdftotext joseph-sheedy-leadership-resume.pdf -` extracts the text in order.
