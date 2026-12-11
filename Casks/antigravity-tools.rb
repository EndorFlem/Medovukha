cask "antigravity-tools" do
  arch arm: "aarch64", intel: "x64"

  version "5.0.6"
  sha256 arm:   "e36ff6f8a3267fe48729c1485da54dd3f04c0c007d6a54ddb157c1dde0403cb4",
         intel: "96fdc6fb3d75580c3709ff6d2791a57f2f4f02d6b90a96fe3683ef6dd43c2702"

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
