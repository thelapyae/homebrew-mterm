cask "mterm" do
  arch arm: "arm64"

  version "1.0.11"
  sha256 "151565e259c0dae6e3d465a511d12f1e2c8fdcf211dd6029ae9652bced5f1cb7"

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
