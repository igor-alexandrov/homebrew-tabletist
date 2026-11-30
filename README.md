# Homebrew tap

The Homebrew formula for [Tabletist](https://igor.works/tabletist/), a fast,
native database client for PostgreSQL, MySQL, SQLite and BigQuery, built
from the release's source with Homebrew's Rust:

```bash
brew install igor-alexandrov/tabletist/tabletist
```

It installs the `tabletist` program, not the app. The app itself is in
Homebrew's own casks:

```bash
brew install --cask tabletist
```

A copy installed with this tap's old cask moves to Homebrew's cask on its
next `brew update` (`tap_migrations.json`).

`Formula/tabletist.rb` is rendered on each release by the
[release workflow](https://github.com/igor-alexandrov/tabletist/blob/main/.github/workflows/release.yml)
from `packaging/homebrew/tabletist-formula.rb.in` in the Tabletist repository.
Change the formula there: an edit made here is replaced by the next release.
