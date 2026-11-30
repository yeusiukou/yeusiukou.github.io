# yeusiukou.github.io

Personal blog and résumé, built with [Hugo](https://gohugo.io) and the
[Beautiful Hugo](https://github.com/halogenica/beautifulhugo) theme (Hugo module).
Terms used here are defined in [GLOSSARY.md](GLOSSARY.md).

## Local development

```sh
brew install hugo go
cp .env.example .env      # then fill in HUGO_PARAMS_RESUMEDOCID
make serve                # http://localhost:1313
```

## Writing a post

Create a page bundle: `content/post/<slug>/index.md` with images next to it.

```yaml
---
title: "My post"
date: 2026-05-12
tags: ["quantum-computing"]
summary: "Optional; shown on the home page instead of the first paragraph."
---
```

- Math: `$inline$`, `\(inline\)` or `$$display$$`, rendered to HTML at build time (KaTeX).
- Images: `![alt](image.png)` is resized, converted to WebP and given a `srcset`.
  Put `{width=300}` on the next line to set its display width.
- Separate paragraphs with a blank line (a single newline does not start a new paragraph).

## Résumé

`/resume` is generated at build time from the **Source Résumé** Google Doc
(`layouts/_partials/func/resume-markdown.html`). Edit the Doc, not this repo.

- The Doc must stay shared as *Anyone with the link → Viewer*.
- Its ID is **not** committed: it lives in `.env` locally and in the
  `RESUME_DOC_ID` Actions secret in CI.
- Phone numbers are stripped; the build fails if one survives.
- Locally the Doc is re-fetched at most hourly (`hugo --ignoreCache` forces it).
  After editing the Doc, re-run the **Deploy** workflow to publish it.

## Deploying (GitHub Pages)

1. Create the public repo `yeusiukou/yeusiukou.github.io` and push `main`.
2. Settings → Secrets and variables → Actions → add `RESUME_DOC_ID`.
3. Settings → Pages → Source: **GitHub Actions**.

Every push to `main` deploys; Actions → Deploy → *Run workflow* redeploys manually.
