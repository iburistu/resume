# resume

[![Automated Upload to S3](https://github.com/iburistu/resume/actions/workflows/compile.yml/badge.svg?branch=main&event=push)](https://github.com/iburistu/resume/actions/workflows/compile.yml)

This repository holds my resume. Content lives in `resume.yaml`, layout in `resume.typ` ([Typst](https://typst.app)).

A GitHub Action compiles the PDF and a `resume.json` copy of the data and uploads both to S3 on commits to `main`. The build fails if the resume runs past one page.

## Build

```sh
typst compile resume.typ resume.pdf
```

You can see the most recent resume [here](https://resume.linkletter.dev)!
