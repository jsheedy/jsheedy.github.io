This resume is built with `resumed` and a vendored copy of
`jsonresume-theme-modern-plain` in `theme-modern-plain-local/`.

The vendored theme removes the upstream theme's four-job work-history limit.

Install dependencies:

```bash
npm install
```

Render HTML:

```bash
npm run render
```

Export PDF:

```bash
npm run export
```

Watch `resume.json` and rebuild both `resume.html` and
`joseph-sheedy-resume.pdf`:

```bash
npm run build
```

Generate the professionally typeset PDF directly from `resume.json`:

```bash
bin/generate-resume
```

Requires Python 3 and Chrome or Chromium; no Python packages are needed.
The PDF uses selectable vector text, clickable contact links, US Letter pages,
and page-break rules that keep each role together. All work history is retained.
The script works from any directory and defaults to `joseph-sheedy-resume.pdf`.

```bash
bin/generate-resume --input resume.json --output /tmp/resume.pdf --html /tmp/resume.html
```

Set `CHROME_BIN` to use a specific browser executable.
