cask "repolens-desktop" do
  version "1.11.0"
  sha256 "3580933c112aca5a80508a48b4d2e70123d3639fab4c262f417751dbe1bcd5f6"

  url "https://github.com/ConteMan/repolens/releases/download/v#{version}/repolens-#{version}.dmg"
  name "Repolens"
  desc "Build and preview documentation sites from Git repositories"
  homepage "https://github.com/ConteMan/repolens"

  livecheck do
    url :url
    regex(/^v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  auto_updates true
  depends_on macos: :ventura

  app "Repolens.app"
end
