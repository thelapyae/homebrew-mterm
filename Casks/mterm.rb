cask "mterm" do
  arch arm: "arm64"

  version "1.0.9"
  sha256 "7dd885e2ea9b66e6884cf38ef6bb5142ef072d67c887baeed47c800363a5dbea"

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
