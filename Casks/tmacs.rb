cask "tmacs" do
  version "0.5.2"
  sha256 "ecf5da17677e5286f940815fc898319cab749f82fbf65712b2a8690ec6333042"

  url "https://github.com/t0mrg/TMacs/releases/download/v#{version}/TMacs.dmg"
  name "TMacs"
  desc "Native macOS client for remote tmux sessions over SSH"
  homepage "https://github.com/t0mrg/TMacs"

  depends_on macos: :sequoia

  app "TMacs.app"

  zap trash: [
    "~/.tmacs",
    "~/Library/Application Support/TMacs",
    "~/Library/Preferences/io.github.t0mrg.TMacs.plist",
    "~/Library/Saved Application State/io.github.t0mrg.TMacs.savedState",
  ]
end
