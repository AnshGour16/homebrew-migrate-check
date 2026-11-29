# Homebrew tap for migrate-check

Install the prebuilt `migrate-check` binary on macOS or Linux. No Go toolchain
or C compiler is needed.

```bash
brew tap AnshGour16/migrate-check
brew install migrate-check
migrate-check version
```

Or as a one-liner:

```bash
brew install AnshGour16/migrate-check/migrate-check
```

The formula supports macOS and Linux on both amd64 and arm64. It installs the
same checksummed archives published on the
[main release page](https://github.com/AnshGour16/migrate-check/releases).

## What is migrate-check?

A static analyzer for Postgres migrations. It reads the SQL, your schema, and
table sizes, then reports the lock mode, whether the statement rewrites the
table, and the safe alternative. It never connects to your database.

```bash
migrate-check check migrations/ --schema schema.sql --stats stats.json
```

See the [main project](https://github.com/AnshGour16/migrate-check) for docs,
rules, and the GitHub Action.

## Updating

The formula is pinned to a release tag. To move to a new release, update the
four URLs and checksums in [`Formula/migrate-check.rb`](Formula/migrate-check.rb).
