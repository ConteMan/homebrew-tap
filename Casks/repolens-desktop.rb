cask "repolens-desktop" do
  version "1.13.0"
  sha256 "6bcbaf902a46853f55bb1bbebf731c7892dbff1819b67f4db8c7f9f81def0261"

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
