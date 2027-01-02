class Broski < Formula
  desc "Keep personal responsibilities across OpenCode sessions"
  homepage "https://github.com/altaywtf/broski"
  url "https://github.com/altaywtf/broski/archive/refs/tags/v0.8.0.tar.gz"
  sha256 "07aa52bae25548d2da27b91d106a819dd6041f1a272893cb77b2dec7662aeabf"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  on_macos do
    on_arm do
      url "https://github.com/altaywtf/broski/releases/download/v0.8.0/broski-0.8.0-macos-arm64.tar.gz"
      sha256 "5cbe79ab616096c25313b3c41e4e5b4a475f1934a200bbafe35c30323328a8d3"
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
