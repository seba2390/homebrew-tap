cask "pistachio" do
  arch arm: "arm64", intel: "x86_64"

  version "0.8.7"
  sha256 arm:   "0c3cc0a04b79f788cc18bf5ffb030266ad4b8ebc1df91005800d78f5c8a123fb",
         intel: "ccd77f94e0c86fe9f09dc6d2b7a4929e6ddea71bc9b52d16867ce5d9d3133bed"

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
