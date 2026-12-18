cask "antigravity-tools" do
  arch arm: "aarch64", intel: "x64"

  version "5.0.7"
  sha256 arm:   "cfccbd8c603ed158a3181e3cabb5df6b3dc548e880623622419928dc503c3c7b",
         intel: "a7272b03534e62d7a67547b9a2968f3b159324fef08f2915e1db083ba3e74ef4"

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
