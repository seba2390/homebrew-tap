cask "ownplayer" do
  version "0.12.0"
  sha256 "e439a43006d97a21d6af20c46708f9f45c23fb3eca8acd9632f732c173db3424"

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
