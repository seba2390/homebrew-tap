cask "pistachio" do
  arch arm: "arm64", intel: "x86_64"

  version "0.8.6"
  sha256 arm:   "0c7d2bcb09c9bfba7e5070554bb4a5ce0de4af6bb99e6587589fe7771a4a8013",
         intel: "cb1ff09f3486e2d160eadfde35d5054f9bca51249abf03f1133092e3acc37154"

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
