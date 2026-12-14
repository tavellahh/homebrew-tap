cask "note-plus-plus" do
  version "1.3.0"
  sha256 "fa99fadd796df115a545277ae9dabfcd644763f745dab9a79afd6a2eec8b7eea"

  url "https://github.com/tavellahh/note-plus-plus/releases/download/v#{version}/Note%2B%2B-#{version}-macOS-universal.zip"
  name "Note++"
  desc "Tabbed text editor in the spirit of the classic Windows editors"
  homepage "https://tavellahh.github.io/note-plus-plus/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Note++.app"

  zap trash: [
    "~/Library/Application Support/Tavella/Note++",
    "~/Library/Preferences/com.tavella.Note++.plist",
    "~/Library/Saved Application State/com.tavella.noteplusplus.savedState",
  ]

  caveats <<~EOS
    Note++ is not notarized by Apple yet. The first time you open it, macOS
    will refuse: go to System Settings > Privacy & Security and click
    "Open Anyway" next to the message about Note++. Only once.
  EOS
end
