cask "kiriterm" do
  version "0.1.0"
  sha256 "8f07e1d0e42dff49e1f7e5aa9fcf81d6a2360967055f083ff8bdc9a0cbd6332f"

  url "https://github.com/seiei-n/kiriterm/releases/download/v#{version}/KiriTerm-#{version}-macos-arm64.dmg"
  name "KiriTerm"
  desc "GPU-accelerated macOS terminal emulator with deep iTerm2 compatibility"
  homepage "https://github.com/seiei-n/kiriterm"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "KiriTerm.app"
  binary "#{appdir}/KiriTerm.app/Contents/MacOS/kiriterm"

  zap trash: [
    "~/.config/kiriterm",
  ]
end
