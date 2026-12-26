# Linux-System-Audit-Toolkit

> A reusable system snapshot that you can regenerate with one command to inspect kernel, uptime, memory, filesystems, identity, and processes.

> A privacy-aware report flow that writes live machine details to ignored, owner-only files while preserving command errors in reports/errors.log.

> A public portfolio repository that shows a sanitized sample, focused commits, a merged pull request, and the annotated v1.0.0 release tag.

![design-preview](./system-design.svg)

---

A Bash and Git portfolio project that produces a readable Linux health snapshot while keeping live machine data out of version control.

## Purpose

The toolkit gives a Linux user one command for collecting kernel, uptime, memory, filesystem, identity, and process information. It also demonstrates how to capture command failures without mixing them into the main report.

## Features

- Generates `reports/latest.txt` from any working directory.
- Captures command failures separately in `reports/errors.log`.
- Applies an owner-only permission mask to generated output.
- Includes `--self-test` to demonstrate nonzero exit-status handling.
- Ignores live machine reports while tracking a sanitized example.
- Preserves the build story through focused commits and a feature branch.

## Run the audit

```bash
chmod u+x linux-audit.sh
./linux-audit.sh
cat reports/latest.txt
```

Run the error-capture test:

```bash
./linux-audit.sh --self-test
cat reports/errors.log
```

## Output safety

Live reports can include usernames, groups, process commands, mount points, and machine details. The `reports` directory is excluded through `.gitignore`; `docs/sample-report.txt` is sanitized for public demonstration.

## Git workflow demonstrated

The repository records a baseline report, a resource-audit feature branch, a deliberately reproduced path bug, a portability and privacy fix, a pull request, and the annotated `v1.0.0` release tag.

## Sample

See `docs/sample-report.txt` for portfolio-safe example output.
