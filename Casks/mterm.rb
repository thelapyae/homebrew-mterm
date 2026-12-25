cask "mterm" do
  arch arm: "arm64"

  version "1.0.8"
  sha256 "b36eb56c242b35f8c5f5e8b2ec5887a4ebb67e76273a7902b459299f84eba5be"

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
