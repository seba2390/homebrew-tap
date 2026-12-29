cask "ownplayer" do
  version "0.8.0"
  sha256 "c218bc690401e17802fa4fec5cd8eed71795645ca513adda54a2f4b5f7541756"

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
