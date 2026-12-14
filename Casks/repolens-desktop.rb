cask "repolens-desktop" do
  version "1.12.0"
  sha256 "f84fa7ed9434c24b7d70e4f3eb3ebab0bec18a82c614cda718c52393cf9bd8e0"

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
