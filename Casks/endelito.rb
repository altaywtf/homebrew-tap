cask "endelito" do
  version "2.0.5"
  sha256 "f8161da58fce864eeaab09c76b70df7b2cd633cd49ff454b55ee42f824428183"

  url "https://github.com/altaywtf/endelito/releases/download/v#{version}/endelito-#{version}-macos-arm64.zip"
  name "Endelito"
  desc "Play Endel soundscapes from the menu bar"
  homepage "https://github.com/altaywtf/endelito/"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Endelito/Endelito.app"
end
