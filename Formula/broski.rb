class Broski < Formula
  desc "Keep personal responsibilities across OpenCode sessions"
  homepage "https://github.com/altaywtf/broski"
  url "https://github.com/altaywtf/broski/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "949eb9bb719a83c1a2bb48c9c9f845a30cbd769cb56ee9765e94c79f191bb565"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  on_macos do
    on_arm do
      url "https://github.com/altaywtf/broski/releases/download/v0.4.0/broski-0.4.0-macos-arm64.tar.gz"
      sha256 "12dddc94632b6d462a2060deb7eea2a94c91df23ba144bb64d8b1ef072078429"
    end
  end

  def install
    bin.install "bin/broski"
    share.install "share/broski"
  end

  test do
    assert_equal "broski #{version}", shell_output("#{bin}/broski --version").strip
    assert_path_exists pkgshare/"server.js"
  end
end
