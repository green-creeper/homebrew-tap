cask "beadboard" do
  version "0.2.0"
  sha256 "90b1dc024c91f19f4addb5e4b7390ac7b0b319b76c3ab357ec6c7b3d56f57a2e"

  url "https://github.com/green-creeper/beadboard/releases/download/v#{version}/Beadboard-v#{version}-macos-arm64.zip"
  name "Beadboard"
  desc "Native GPU-accelerated multi-project desktop control plane for Beads (bd)"
  homepage "https://github.com/green-creeper/beadboard"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Beadboard.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Beadboard.app"],
                   sudo: false
  end

  zap trash: [
    "~/.config/beadboard",
  ]

  caveats <<~EOS
    Beadboard requires the Beads CLI (`bd` v1.4.0+):
      https://github.com/gastownhall/beads
  EOS
end
