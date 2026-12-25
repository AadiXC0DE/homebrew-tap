cask "graphe" do
  arch arm: "arm64", intel: "x64"

  version "2.0.1"
  sha256 arm:   "8d28a287872a746f2486de54479018e8903846f0dfa35f81956f9fbe43e0b12b",
         intel: "483e6f01154048686a31c66a536cdd387748836619c6b275d5d6c76b89df2edc"

  # The zip is the smaller download, and Homebrew has nothing to mount.
  url "https://github.com/AadiXC0DE/graphe/releases/download/v#{version}/Graphe-#{version}-#{arch}.zip",
      verified: "github.com/AadiXC0DE/graphe/"
  name "Graphe"
  desc "Desktop app for working with coding agents"
  homepage "https://usegraphe.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates false
  depends_on macos: :ventura

  app "Graphe.app"

  # Not ~/.pi, which belongs to Pi, and never a project folder.
  zap trash: [
    "~/Library/Application Support/Graphe",
    "~/Library/Caches/xyz.graphe",
    "~/Library/Preferences/xyz.graphe.plist",
    "~/Library/Saved Application State/xyz.graphe.savedState",
  ]

  caveats <<~EOS
    Graphe is ad-hoc signed, not notarized by Apple. On first launch macOS
    may require approval through "Open Anyway" in System Settings,
    Privacy & Security. This cask does not bypass Gatekeeper.
  EOS
end
