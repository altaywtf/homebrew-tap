class Broski < Formula
  desc "Keep personal responsibilities across OpenCode sessions"
  homepage "https://github.com/altaywtf/broski"
  url "https://github.com/altaywtf/broski/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "26801e9d9e694a8515610083ef09b1895aa5a1dec65c2d8dbf6ba3f03fc62703"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  on_macos do
    on_arm do
      url "https://github.com/altaywtf/broski/releases/download/v0.3.0/broski-0.3.0-macos-arm64.tar.gz"
      sha256 "8e287501a33881a8a8de1f45dceafdefb6f5d5efee0edefec6cd4dacd423d651"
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
