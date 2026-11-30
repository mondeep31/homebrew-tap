class Mbright < Formula
  desc "Per-monitor brightness control for Apple Silicon: CLI, menu bar and hotkeys"
  homepage "https://github.com/mondeep31/mbright"
  url "https://github.com/mondeep31/mbright/archive/refs/tags/v0.3.2.tar.gz"
  sha256 "83f0270dcc6bef3fb62cc90f5ef5786ebb339e36051cf538daef6732f514aede"
  license "MIT"
  head "https://github.com/mondeep31/mbright.git", branch: "main"

  depends_on arch: :arm64
  depends_on macos: :ventura

  def install
    system "swift", "build", "--disable-sandbox", "--configuration", "release"
    bin.install ".build/release/mbright"
    pkgshare.install "assets", "skills"
  end

  def caveats
    <<~EOS
      Finish setup (menu bar app, hotkeys, start at login):
        mbright install

      Then allow "mbright" in System Settings → Privacy & Security → Accessibility
      (only the hotkeys need it).

      After `brew upgrade mbright`, run `mbright install` again.

      Agent skill for Claude Code, Codex and others:
        ln -s #{opt_pkgshare}/skills/mbright ~/.claude/skills/mbright
    EOS
  end

  test do
    assert_match "USAGE", shell_output("#{bin}/mbright --help")
  end
end
