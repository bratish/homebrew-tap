class Raquet < Formula
  desc "Interactive terminal HTTP client"
  homepage "https://raquet.in"
  url "https://github.com/bratish/raquet/releases/download/v0.2.0/raquet-0.2.0-source.tar.gz"
  version "0.2.0"
  sha256 "c2c53672ee267ab2520467ddd2e79e026abecf65db9aade2b0e3da05f66ad8a8"
  license "MIT"

  depends_on "rust" => :build
  depends_on :macos
  depends_on arch: :arm64

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args
    man1.install "docs/raquet.1"
    doc.install "LICENSE", "README.md", "COMMANDS.md", "THEMING.md", "config.example.toml", "third-party"
  end

  test do
    assert_equal "raquet #{version}", shell_output("#{bin}/raquet --version").strip
    assert_match "Usage: raquet", shell_output("#{bin}/raquet --help")
    assert_path_exists doc/"third-party/notices/NOTICES.txt"
  end
end
