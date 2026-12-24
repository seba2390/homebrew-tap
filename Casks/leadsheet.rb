cask "leadsheet" do
  version "0.1.6"
  sha256 "a01446c9f66fae5ee9c47588d5baba6f1dcf61d2d7a5e1d3b88baa90a60ea531"

  url "https://github.com/seba2390/guitar-leadsheet/releases/download/v#{version}/Leadsheet-v#{version}-macos-universal.zip"
  name "Leadsheet"
  desc "Turn a recording or a YouTube/Instagram link into a guitar lead sheet"
  homepage "https://github.com/seba2390/guitar-leadsheet"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :big_sur
  depends_on formula: ["python@3.11", "ffmpeg", "lilypond"]

  app "Leadsheet.app"

  # The app is not notarized yet; without this, macOS blocks its first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Leadsheet.app"]
  end

  zap trash: [
    "~/Library/Application Support/Leadsheet",
    "~/Library/Saved Application State/com.seba2390.leadsheet.savedState",
  ]

  caveats <<~EOS
    On first launch Leadsheet downloads its engine and models once (about 2 GB).
  EOS
end
