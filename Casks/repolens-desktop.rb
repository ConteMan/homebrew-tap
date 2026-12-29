cask "repolens-desktop" do
  version "1.12.2"
  sha256 "b6e7c63d38d9b1185ade965d1dd21b9a8261f7fe6717f42cfb43e142fb8a436a"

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
