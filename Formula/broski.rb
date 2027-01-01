class Broski < Formula
  desc "Keep personal responsibilities across OpenCode sessions"
  homepage "https://github.com/altaywtf/broski"
  url "https://github.com/altaywtf/broski/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "77341f0e6260b4aed8be7bc119f8aea14e5d2a8a900150235b4133d422500a77"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  on_macos do
    on_arm do
      url "https://github.com/altaywtf/broski/releases/download/v0.2.1/broski-0.2.1-macos-arm64.tar.gz"
      sha256 "c05f087c28c6b9680757d6cc4e3ebde0760a029a52c940d1602fd8b18a1a43a8"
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
