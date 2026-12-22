cask "kiriterm" do
  version "0.2.0"
  sha256 "6f1125e7c46f81804da5ade68bac6c1f715de36094b96e0d7e9e8a19a6ecc553"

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
