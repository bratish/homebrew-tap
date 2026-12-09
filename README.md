# Homebrew tap

This tap contains the formula for [Raquet](https://github.com/bratish/raquet), a terminal HTTP client. On compatible Apple Silicon Macs, Homebrew downloads a prebuilt package (a *bottle*). You don’t need Rust or LLVM to install it.

Install Raquet on an Apple Silicon Mac:

```sh
brew install bratish/tap/raquet
raquet --version
```

Run `raquet` in a terminal to open the client. To remove it, use `brew uninstall bratish/tap/raquet`. The bottle is built on macOS 15 arm64; Intel Macs are not supported by this formula. If Homebrew proposes installing Rust or LLVM, it has selected a source build. Cancel if that isn’t what you want.

## Test a bottle

The **Raquet bottle** workflow has two modes:

- `candidate` builds a bottle on Apple Silicon macOS 15. Separate macOS 15 and 26 runners install it from an empty cache with the ordinary install command. The checks require a poured-bottle receipt, unchanged Rust and LLVM installations, no source download, and a successful uninstall that leaves user data in place.
- `public-install` repeats the install checks against the real release URL and tap. It does not build or publish anything.

For a release, download the passing candidate artifact. Verify the bottle's SHA-256 against its metadata, upload the **unchanged** bottle under the public filename from that metadata, then apply the generated bottle block to the formula. Don't publish the metadata file as a bottle, overwrite an existing bottle, or change the source checksum. Run `public-install` after the formula is live.

## Test the source build

In GitHub Actions, open **Test Raquet on macOS** and choose **Run workflow** on `main`. Use `rehearsal` before the source asset is published. It builds the source archive from the pinned public Raquet commit and puts it in Homebrew's cache only if it matches the formula's SHA-256. If the digest differs, check the archive inputs before changing the formula.

Once the release asset is live, run the workflow again in `public-download` mode. That run starts with an empty cache and fetches the archive from the formula URL. Both runs install through Homebrew, run the formula and terminal tests, check the man page and notices, and uninstall on a disposable runner. Neither workflow mode publishes anything.
