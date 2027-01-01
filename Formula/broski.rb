class Broski < Formula
  desc "Keep personal responsibilities across OpenCode sessions"
  homepage "https://github.com/altaywtf/broski"
  version "0.2.0"
  url "https://github.com/altaywtf/broski/releases/download/v#{version}/broski-#{version}-macos-arm64.tar.gz"
  sha256 "ce791ba03a2fb9afefb194b51d41f1b732f8a5b11f4dd5a606084a4dc07dbec2"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "bin/broski"
    share.install "share/broski"
  end

  test do
    assert_equal "broski #{version}", shell_output("#{bin}/broski --version").strip
    assert_path_exists share/"broski/server.js"
  end
end
