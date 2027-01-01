cask "endelito" do
  version "2.0.6"
  sha256 "bf5a7d3310d9fbc7ec980a6a50ff41600ce5d42e7a3afdf72051dd154afae39a"

  url "https://github.com/altaywtf/endelito/releases/download/v#{version}/endelito-#{version}-macos-arm64.zip"
  name "Endelito"
  desc "Play Endel soundscapes from the menu bar"
  homepage "https://github.com/altaywtf/endelito/"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Endelito/Endelito.app"
end
