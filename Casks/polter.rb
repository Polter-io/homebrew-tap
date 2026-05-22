cask "polter" do
  version "1.0.0"

  on_arm do
    sha256 "PLACEHOLDER_ARM64_SHA256"
    url "https://github.com/LukaszOleniuk/polter.io/releases/download/v#{version}/Polter.io_#{version}_aarch64.dmg"
  end

  on_intel do
    sha256 "PLACEHOLDER_X64_SHA256"
    url "https://github.com/LukaszOleniuk/polter.io/releases/download/v#{version}/Polter.io_#{version}_x64.dmg"
  end

  name "Polter.io"
  desc "Intelligent API emulator and reverse proxy"
  homepage "https://polter.io"

  auto_updates true
  depends_on macos: ">= :monterey"

  app "Polter.io.app"

  zap trash: [
    "~/Library/Application Support/io.polter.app",
    "~/Library/Caches/io.polter.app",
    "~/Library/Preferences/io.polter.app.plist",
    "~/Library/Saved Application State/io.polter.app.savedState",
  ]
end
