cask "leadsheet" do
  version "0.1.0"
  sha256 "4f28648057fe01c63246290898d96fc49b8c720be31d44a874867de025cfe636"

  url "https://github.com/seba2390/guitar-leadsheet/releases/download/v#{version}/Leadsheet-v#{version}-macos-universal.zip"
  name "Leadsheet"
  desc "Turn a recording or a YouTube/Instagram link into a guitar lead sheet"
  homepage "https://github.com/seba2390/guitar-leadsheet"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :big_sur
  depends_on formula: ["python@3.11", "ffmpeg", "lilypond", "git"]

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
