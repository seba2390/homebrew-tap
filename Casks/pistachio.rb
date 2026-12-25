cask "pistachio" do
  arch arm: "arm64", intel: "x86_64"

  version "0.8.8"
  sha256 arm:   "f55e5b64b7d8ccc75b6d61fcf4358792eb7bcecd6035d9de75b6fe01ff6dcdc2",
         intel: "c58a6ca0cb065f9d21d28b3ca4669ce79b2f56af00c2f831680e4c0fab488c30"

  url "https://github.com/seba2390/pistachio/releases/download/v#{version}/Pistachio-v#{version}-macos-#{arch}.zip"
  name "Pistachio"
  desc "Native desktop app for the pi coding agent"
  homepage "https://github.com/seba2390/pistachio"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :big_sur

  app "Pistachio.app"

  # The app is not notarized yet; without this, macOS blocks its first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Pistachio.app"]
  end

  zap trash: [
    "~/.pi/agent/pistachio",
    "~/Library/Saved Application State/dev.pistachio.app.savedState",
  ]

  caveats <<~EOS
    Pistachio runs pi (https://pi.dev). If you don't have it, Pistachio offers to
    install it when it opens.
  EOS
end
