class Broski < Formula
  desc "Keep personal responsibilities across OpenCode sessions"
  homepage "https://github.com/altaywtf/broski"
  url "https://github.com/altaywtf/broski/archive/refs/tags/v0.6.0.tar.gz"
  sha256 "b454927bc04353eef41aeefc49d26914d8fe4b756159e4f6e4bf8aa1b229b80a"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  on_macos do
    on_arm do
      url "https://github.com/altaywtf/broski/releases/download/v0.6.0/broski-0.6.0-macos-arm64.tar.gz"
      sha256 "f0f964c4b08ac577a38b39bdc41b4278e08efbb284e9216ac40d61b0fb9bb97e"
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
