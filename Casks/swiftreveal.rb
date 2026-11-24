cask "swiftreveal" do
  arch arm: "arm64", intel: "x86_64"

  version "0.10.0"
  on_arm do
    sha256 "3d609592cc7dab3a53291655cc783553f519ce24e81e6c46aef9dc04c3ebab7b"
  end
  on_intel do
    sha256 "4d4bf6076b2a08b3168e34db062e8ebf030181441c5dc2c051f44dc63d1a798d"
  end

  url "https://github.com/t0mrg/swiftreveal/releases/download/v#{version}/SwiftReveal-macOS-#{arch}.zip"
  name "SwiftReveal"
  desc "Native editor for structured slide presentations"
  homepage "https://github.com/t0mrg/swiftreveal"

  depends_on macos: :sonoma

  app "SwiftReveal.app"

  caveats <<~EOS
    SwiftReveal is ad-hoc signed and is not yet notarized by Apple.
    macOS may block the first launch. Follow the first-launch instructions at:
      https://github.com/t0mrg/swiftreveal#install
  EOS
end
