cask "antigravity-tools" do
  arch arm: "aarch64", intel: "x64"

  version "5.0.5"
  sha256 arm:   "29fc4d40cce1b8840ba94a8a1fd0d4d6bc955bfce121ff56b14bc9395b03eafe",
         intel: "3d12a235104b5ccc5226cd7398bb57c1a8759819247969b8f9392d928145b748"

  url "https://github.com/lbjlaq/Antigravity-Manager/releases/download/v#{version}/Antigravity.Tools_#{version}_#{arch}.dmg"
  name "Antigravity Tools"
  desc "Antigravity account manager and API proxy"
  homepage "https://github.com/lbjlaq/Antigravity-Manager"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true

  app "Antigravity Tools.app"
  binary "#{appdir}/Antigravity Tools.app/Contents/MacOS/antigravity-tools"

  # Upstream ships a linker ad-hoc signature and documents this app-specific fix.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/Antigravity Tools.app"],
        must_succeed: false
  end
end
