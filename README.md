# Resume

My resume in English and German, written in LaTeX. A small web page at [resume.fynn-koch.de](https://resume.fynn-koch.de) shows the PDFs and lets the visitor switch the language.

## Requirements

| Tool     | Version |
| -------- | ------- |
| TeX Live | 2026    |

On Arch Linux, install `texlive-meta` and `texlive-langgerman`. The German resume needs `texlive-langgerman` for the hyphenation of `ngerman`.

## Structure

```
resume-layout.tex   Packages, page layout and commands of both resumes
resume_en.tex       Content of the English resume
resume_de.tex       Content of the German resume
resume_*.pdf        Built PDFs that the web page serves
index.html          Web page with the PDF viewer and the language switch
nginx.conf          Web server of the Docker image
```

## Run locally

| Command                      | Effect                              |
| ---------------------------- | ----------------------------------- |
| `latexmk -pdf resume_en.tex` | Builds the English PDF              |
| `latexmk -pdf resume_de.tex` | Builds the German PDF               |
| `latexmk -c`                 | Removes the build files except PDFs |

The Docker container publishes no port, because Traefik reaches it through the external network `proxy-net`. To check the result locally, open the PDFs directly.

## Deployment

1. Build both PDFs.
2. Commit the `.tex` files and the PDFs.
3. Start the Jenkins job. It builds the Docker image and restarts the container.

Traefik routes `resume.fynn-koch.de` to the container.

## Decisions

**PDFs in Git.** The Docker image only copies the PDFs. So the image needs no TeX installation, and the build takes a few seconds.

**One layout file.** Both resumes load `resume-layout.tex`. The language comes as a class option, for example `\documentclass[a4paper,11pt,ngerman]{article}`, and `babel` takes it from there.

**Template.** The layout is based on the resume template by Jake Gutierrez under the MIT license. The license note stays at the top of `resume-layout.tex`.
