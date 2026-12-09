# Homebrew tap

This tap contains the formula for [Raquet](https://github.com/bratish/raquet), a terminal HTTP client. It builds from source on Apple Silicon. Homebrew supplies Rust for the build.

The 0.2.0 formula is being tested. Once the release archive is available and the public install has passed, the install command will be:

```sh
brew install bratish/tap/raquet
```

## Test the formula

In GitHub Actions, open **Test Raquet on macOS** and choose **Run workflow** on `main`. Use `rehearsal` before the source asset is published. It builds the source archive from the pinned public Raquet commit and puts it in Homebrew's cache only if it matches the formula's SHA-256. If the digest differs, check the archive inputs before changing the formula.

Once the release asset is live, run the workflow again in `public-download` mode. That run starts with an empty cache and fetches the archive from the formula URL. Both runs install through Homebrew, run the formula and terminal tests, check the man page and notices, and uninstall on a disposable runner. Neither workflow mode publishes anything.
