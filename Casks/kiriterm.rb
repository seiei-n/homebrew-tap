cask "kiriterm" do
  version "0.3.1"
  sha256 "9b5e49ced88d5426807ad6905fd7798f56446e1b0b5759b835712d8c158f456f"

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
