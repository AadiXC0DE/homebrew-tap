cask "graphe" do
  arch arm: "arm64", intel: "x64"

  version "2.0.2"
  sha256 arm:   "0715a0509e1e262b6a7cf3bb2daa824a2103d35e1f491182238b7a86a1cab342",
         intel: "8bc5057a395809d57de8d83bf9fe0d729b91efe2b22177264e735e2feff930b6"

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
