cask "mterm" do
  arch arm: "arm64"

  version "1.0.10"
  sha256 "dabc650c2fbc67ea92f1819720579c742130e8e74a3f931ebab3e96bd14423af"

  url "https://mterm.thelapyae.com/downloads/mterm-#{version}-macos-#{arch}.zip"
  name "mterm"
  desc "Terminal with proper Burmese script support"
  homepage "https://mterm.thelapyae.com/"

  livecheck do
    url "https://github.com/thelapyae/mterm/releases/latest"
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "mterm.app"
end
