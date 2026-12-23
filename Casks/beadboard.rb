cask "beadboard" do
  version "0.1.0"
  sha256 "70ba80ce00cf7590893de82f946eacbfc70ad8fbb8f357f4e978374b3f6c3fb4"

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
