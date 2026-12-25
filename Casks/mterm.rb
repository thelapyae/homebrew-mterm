cask "mterm" do
  arch arm: "arm64"

  version "1.0.12"
  sha256 "c043f04e224446ba0f06857fe30d6d738e5636593369148eb6a3fce6c219ad28"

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
