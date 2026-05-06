cask "mterm" do
  arch arm: "arm64"

  version "1.0.6"
  sha256 "6d34a807fca45ce27b562c94f386faa3d60d7f0c83a095d2db1b032f35110cc9"

  url "https://github.com/thelapyae/mterm/releases/download/v#{version}/mterm-mac-#{arch}.dmg"
  name "mterm"
  desc "Terminal with proper Burmese script support"
  homepage "https://mterm.thelapyae.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64

  app "mterm.app"
end
