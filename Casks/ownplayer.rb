cask "ownplayer" do
  version "0.14.0"
  sha256 "90660c6d4fbc4dee419fbe7148814410d608f6437b4e75d64b39fb85dd15a286"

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
