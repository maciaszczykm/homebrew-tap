cask "insomnia" do
  version "1.2.1"
  sha256 "9b087a3044d646cbe91bd9b3fc324eed4d4efc337b6c8d450192674c30c55e31"

  url "https://github.com/maciaszczykm/insomnia/releases/download/v#{version}/Insomnia-#{version}.zip"
  name "Insomnia"
  desc "Menu bar app that keeps the computer awake"
  homepage "https://github.com/maciaszczykm/insomnia"

  # Homebrew's own insomnia cask, an API client, installs an app with the same name.
  conflicts_with cask: "homebrew/cask/insomnia"
  depends_on macos: :sonoma

  app "Insomnia.app"
  binary "#{appdir}/Insomnia.app/Contents/MacOS/Insomnia", target: "insomnia"

  # Insomnia is signed ad hoc and not notarized by Apple, so macOS would refuse to open the
  # downloaded app. Taking the quarantine mark off skips that check for this app.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Insomnia.app"]
  end

  uninstall quit: "io.github.maciaszczykm.insomnia"

  zap trash: "~/Library/Preferences/io.github.maciaszczykm.insomnia.plist"

  caveats <<~EOS
    Insomnia is not notarized by Apple. This cask takes the quarantine mark off the app so
    that macOS opens it. If you would rather build it yourself, see "Build from source" at
    #{homepage}

    Insomnia is not affiliated with Kong's Insomnia, the API client.
  EOS
end
