# Homebrew tap

Both packages require Apple silicon. [Broski](https://github.com/altaywtf/broski)
requires macOS 15 or later. [Endelito](https://github.com/altaywtf/endelito)
requires macOS 13 or later.

```sh
brew install altaywtf/tap/broski
brew install --cask altaywtf/tap/endelito
```

If you installed Endelito from a ZIP, quit it and move the old app out of
Applications first.

If you installed Broski from `altaywtf/broski`, add the shared tap before
reinstalling. Homebrew records the new tap even when the version hasn't changed.

```sh
brew update
brew tap altaywtf/tap
brew reinstall altaywtf/tap/broski
```

Quit Endelito before upgrading:

```sh
brew upgrade altaywtf/tap/broski
brew upgrade --cask altaywtf/tap/endelito
```

## Release checks

Every six hours, the [Homebrew workflow](https://github.com/altaywtf/homebrew-tap/actions/workflows/packages.yml)
checks the latest stable GitHub releases against each project's Wax track.
It verifies the signed source commit, immutable release assets, SHA-256
checksums and GitHub build attestations. Broski has an ad hoc signature.
Endelito has a notarized Developer ID signature.

On a version change, a macOS runner tests both installs before a separate
job opens a signed update PR for review. The workflow never approves or
merges PRs. Use **Run workflow** on `main` to check again.

With an authenticated GitHub CLI, run `bash scripts/releases` to verify the
pinned versions or `bash scripts/releases update` to prepare local updates.
`bash scripts/install` installs both packages on a clean Apple silicon runner.
