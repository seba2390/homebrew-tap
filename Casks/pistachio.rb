cask "pistachio" do
  arch arm: "arm64", intel: "x86_64"

  version "0.8.9"
  sha256 arm:   "8ee03fe60c1aa0bbf58b3ca7dd42de3867a35c8d66673f3744418a93bf82487d",
         intel: "1dcb87c8a0281126e3603dfbac1e2dba53359a621a6d871e7834dac7067517c3"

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
