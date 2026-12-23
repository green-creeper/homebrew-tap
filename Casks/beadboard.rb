cask "beadboard" do
  version "0.1.0"
  sha256 "52c53757e7fe2eed5cc962ce07e31834e2634eeac1123117bbcca6232677adc0"

  url "https://github.com/green-creeper/beadboard/releases/download/v#{version}/Beadboard-v#{version}-macos-arm64.zip"
  name "Beadboard"
  desc "Native GPU-accelerated multi-project desktop control plane for Beads (bd)"
  homepage "https://github.com/green-creeper/beadboard"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Beadboard.app"

  zap trash: [
    "~/.config/beadboard",
  ]

  caveats <<~EOS
    Beadboard requires the Beads CLI (`bd` v1.4.0+):
      https://github.com/gastownhall/beads

    Because this build is not yet Apple-notarized, if macOS Gatekeeper blocks first launch, run:
      xattr -dr com.apple.quarantine /Applications/Beadboard.app
  EOS
end
