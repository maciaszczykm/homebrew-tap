cask "twinkle" do
  version "1.5.0"
  sha256 "89c5db0594a15ac279fffa693f3d97c90b7c4b835086d287702c8504f09e56d6"

  url "https://github.com/maciaszczykm/twinkle/releases/download/v#{version}/Twinkle-#{version}.zip"
  name "Twinkle"
  desc "Menu bar switcher for Claude and Codex desktop app profiles"
  homepage "https://github.com/maciaszczykm/twinkle"

  depends_on macos: :sonoma

  app "Twinkle.app"
  binary "#{appdir}/Twinkle.app/Contents/MacOS/Twinkle", target: "twinkle"

  # Twinkle is signed ad hoc and not notarized by Apple, so macOS would refuse to open the
  # downloaded app. Taking the quarantine mark off skips that check for this app.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Twinkle.app"]
  end

  uninstall quit: "io.github.maciaszczykm.twinkle"

  zap trash: [
    "~/Library/Preferences/io.github.maciaszczykm.twinkle.plist",
    "~/Library/Preferences/local.twinkle.plist",
  ]

  caveats <<~EOS
    Twinkle is not notarized by Apple. This cask takes the quarantine mark off the app so
    that macOS opens it. If you would rather build it yourself, see "Build from source" at
    #{homepage}

    Twinkle is not affiliated with Anthropic or OpenAI.
  EOS
end
