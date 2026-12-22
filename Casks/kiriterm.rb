cask "kiriterm" do
  version "0.3.0"
  sha256 "18efe3b1f72c714390a374187f73a745adbcf41095986740ecf22e32d4b36bf8"

  url "https://github.com/seiei-n/kiriterm/releases/download/v#{version}/KiriTerm-#{version}-macos-arm64.dmg"
  name "KiriTerm"
  desc "GPU-accelerated macOS terminal emulator with deep iTerm2 compatibility"
  homepage "https://github.com/seiei-n/kiriterm"

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "KiriTerm.app"
  binary "#{appdir}/KiriTerm.app/Contents/MacOS/kiriterm"

  zap trash: [
    "~/.config/kiriterm",
  ]
end
