cask "polter" do
  version "1.0.1"

  on_arm do
    sha256 "90f5a5195253dfff5704bc787e4e70e07be5b64d8fad42d3635dbac1ee222723"
    url "https://github.com/LukaszOleniuk/polter.io/releases/download/v1.0.1/Polter.io_1.0.1_aarch64.dmg"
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
