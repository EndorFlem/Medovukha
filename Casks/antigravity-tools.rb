cask "antigravity-tools" do
  arch arm: "aarch64", intel: "x64"

  version "5.0.8"
  sha256 arm:   "61417eb73d501e062f85ceae91d6a844142af69cc19b5c8dbe49abb968e5e274",
         intel: "32f6fd80aa74ae9c0f882138b01eb870df4e68e7f138b91969d30c9b7aacf254"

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
