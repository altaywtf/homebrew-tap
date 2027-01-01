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

**Broski:** its release workflow updates the formula. It pushes a signed
candidate, waits for [Verify](.github/workflows/verify.yml) to install it here,
then moves `main` forward. The release run fails if the tap doesn't end up on
the new version.

**Endelito:** every six hours the same workflow checks the latest release. It
verifies the signed commit, checksum and build attestation, tests the install
and opens an update PR. Use **Run workflow** on `main` to check sooner.

With an authenticated GitHub CLI, run `bash scripts/releases` to verify the
pinned Endelito release. `bash scripts/install` installs both packages on a
clean Apple silicon runner.
