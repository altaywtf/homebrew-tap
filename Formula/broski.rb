class Broski < Formula
  desc "Keep personal responsibilities across OpenCode sessions"
  homepage "https://github.com/altaywtf/broski"
  url "https://github.com/altaywtf/broski/archive/refs/tags/v0.7.0.tar.gz"
  sha256 "122fa2f30c26323e09baab60e003ee405bfb03c982b3d629e3d07dd839264582"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  on_macos do
    on_arm do
      url "https://github.com/altaywtf/broski/releases/download/v0.7.0/broski-0.7.0-macos-arm64.tar.gz"
      sha256 "a92535e89d86d2448c732132b7ddb53d8393718c3850ee78e61b47a3ae9d3af0"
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
