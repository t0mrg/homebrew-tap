cask "marimo-desktop" do
  version "0.1.1"
  sha256 "41c9c51db7d2324650cfe639b6a0eca3e56cd02252fb1200e52df106b22956ad"

  url "https://github.com/t0mrg/MarimoDesktop/releases/download/v#{version}/MarimoDesktop.zip"
  name "Marimo Desktop"
  desc "Native app for Marimo notebooks"
  homepage "https://github.com/t0mrg/MarimoDesktop"

  depends_on macos: :tahoe

  app "MarimoDesktop.app"

  zap trash: "~/Library/Application Support/MarimoDesktop"
end
