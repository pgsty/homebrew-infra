# Contributing

This tap packages release artifacts. It does not publish upstream projects.
Keep source releases and tap updates as separate reviewable gates.

## Update existing formulae

The scheduled workflow runs the same command maintainers can run locally:

```bash
brew ruby -- scripts/update-formulae.rb
git diff -- Formula
./scripts/check.sh
```

The updater selects the highest eligible release version with binary assets,
excluding drafts and prereleases. It compares versions rather than publication
dates, so a later maintenance-branch release cannot displace a newer version.
It requires every OS/CPU asset declared for each formula, reads the GitHub-computed
SHA-256 digests, and only then rewrites Formula files. An empty, source-only
Release is skipped with a warning; a non-empty Release that is missing a
required platform asset still fails the update, so the tap never invents a
download URL or publishes a partial matrix.

Use `--check` in verification jobs and `--formula NAME` for focused work:

```bash
brew ruby -- scripts/update-formulae.rb --check
brew ruby -- scripts/update-formulae.rb --formula pig
```

The daily job selects each upstream release once per channel. It loads and
audits the rendered formulae without fetching a second set of release tags.
When there are changes, it updates `automation/formula-updates`, opens or
refreshes a PR against `main`, and dispatches the branch tests.

Automatic PR creation requires **Allow GitHub Actions to create and approve
pull requests** in the organization and repository Actions settings. The
workflow only creates PRs. If GitHub explicitly blocks creation, use the
comparison link in the job summary to open the PR. Branch tests still run.
Other GitHub errors fail the job.

Barn's prebuilt formula is part of `PgstyInfra::Catalog`. From 1.0.0 it follows
the stable release channel and excludes drafts and prereleases, while still
requiring all four platform assets. Plain versions such as `1.0.0` use
Homebrew's URL-based version detection. Verify with
`brew install pgsty/infra/barn` and `brew test pgsty/infra/barn`.

## Add a release formula

1. Use tagged upstream binaries for Darwin/Linux on arm64/amd64 by default.
   For a platform exception, set `platforms` in the catalog, match the Homebrew
   requirements, and document the exception in `CANDIDATES.md`.
   Do not point a Formula at a mutable branch artifact.
2. Add a Formula with one `# update: <platform>` marker immediately before each
   URL/SHA pair.
3. Add its release and asset-name contract to `PgstyInfra::Catalog` in
   `scripts/update-formulae.rb`.
4. Extend `test/update_formulae_test.rb` and both README formula tables.
5. Run `./scripts/check.sh`, then install and test the Formula on at least one
   real supported host.

Universal macOS archives can back both Darwin markers with the same URL and
SHA-256. Verify that both CPU architectures are present and retain separate
Linux mappings; the updater must still reject a release missing either one.

Use the `Homebrew CI` workflow's `smoke` dispatch to install and test the
supported formulae on GitHub-hosted Apple Silicon and Linux runners.
Keep all four Barn downloads in the formula. Skip Intel Mac runners and
simulated Intel Mac checks when publishing or testing the tap.
Run `brew ruby -- scripts/update-formulae.rb --list-supported` to preview
the selection on the current host.

Homebrew CI validates the pinned formulae and their installation behavior.
Release freshness is checked by the scheduled updater and `scripts/check.sh`,
so a new upstream release does not make an unchanged commit or unrelated PR
fail CI.

## Delivery gates

Report these independently: local audit/test, commit, push, GitHub Actions,
upstream tag/release, and end-user `brew install` verification. A successful
source build is not proof that a release asset or Tap Formula exists.
