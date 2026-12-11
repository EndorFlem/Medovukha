cask "antigravity-unlocker" do
  version "2.39.0.2"
  sha256 "f90f5e9b56609c3486b1608dac942b0c7f705ac4377f7c4e65058de31b8663bb"

  url "https://github.com/confeden/Antigravity/releases/download/v#{version}/AG_#{version}_macos.tar.gz"
  name "Antigravity Unlocker"
  desc "Antigravity regional access patcher and local routing helper"
  homepage "https://github.com/confeden/Antigravity"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  suite "AG_#{version}_macos", target: "Antigravity Unlocker"

  command_wrapper "antigravity-unlocker", content: <<~SH
    #!/bin/sh
    cd "#{appdir}/Antigravity Unlocker" || exit 1
    exec ./ag_unlocker "$@"
  SH

  # Match the app-specific quarantine removal in the vendor's .command launcher.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/Antigravity Unlocker"],
        must_succeed: false
  end

  caveats <<~EOS
    Run antigravity-unlocker for the graphical interface, or antigravity-unlocker --tui.
    The vendor requires a free activation key from its Telegram group; see the homepage.
    Before uninstalling, disable the unlocker's features in its interface to restore
    patched files and remove its background services.
  EOS
end
