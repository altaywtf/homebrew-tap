class Broski < Formula
  desc "Keep personal responsibilities across OpenCode sessions"
  homepage "https://github.com/altaywtf/broski"
  version "0.1.0"
  url "https://github.com/altaywtf/broski/releases/download/v#{version}/broski-#{version}-macos-arm64.tar.gz"
  sha256 "046c180a563a06dca647e9ec0933ef6eab224931730cd84f324410b4f117538b"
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
