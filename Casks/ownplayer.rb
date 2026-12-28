cask "ownplayer" do
  version "0.2.0"
  sha256 "6889f2d032fd310c7b91664b4c3cdaf9bfa6700aeda0d07acf53d1c27d10b3bb"

  url "https://github.com/seba2390/OwnPlayer/releases/download/v#{version}/OwnPlayer-#{version}-macos-arm64.zip"
  name "OwnPlayer"
  desc "Player for the music you own"
  homepage "https://github.com/seba2390/OwnPlayer"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on formula: "ffmpeg"
  depends_on macos: :sequoia

  app "OwnPlayer.app"

  # The app is not notarized yet; without this, macOS blocks its first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/OwnPlayer.app"]
  end

  # The library itself (~/.config/ownplayer-blood) is kept: it holds playlists and play counts.
  zap trash: [
    "~/.cache/ownplayer-blood",
    "~/Library/Saved Application State/io.github.seba2390.ownplayer.savedState",
  ]
end
