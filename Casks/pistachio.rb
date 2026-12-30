cask "pistachio" do
  arch arm: "arm64", intel: "x86_64"

  version "0.9.1"
  sha256 arm:   "8d94ac463b1796358e3e09da66957f341f29ca3ad9ac2ca88b2fc91117cba3d6",
         intel: "56b718fa19de66abcee44b03a0f6fd8e97dcae88aaf6a41ce6fb740a9c560de4"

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
