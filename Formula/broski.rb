class Broski < Formula
  desc "Keep personal responsibilities across OpenCode sessions"
  homepage "https://github.com/altaywtf/broski"
  url "https://github.com/altaywtf/broski/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "0a85ab7815740afbbf83a9730bc06f1a639639c304a0c5fc9a9dabe04b8f513f"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  on_macos do
    on_arm do
      url "https://github.com/altaywtf/broski/releases/download/v0.5.0/broski-0.5.0-macos-arm64.tar.gz"
      sha256 "6c0bea5e7c7ff5768ccb70ff902294f24317f2c8cd22903ec1dc99543b0d147f"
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
