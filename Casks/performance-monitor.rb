cask "performance-monitor" do
  version "1.5.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000" # set by the release workflow

  url "https://github.com/mariotristan/performancemonitor/releases/download/v#{version}/PerformanceApp.zip"
  name "Performance Monitor"
  desc "Menu bar app for real-time system metrics"
  homepage "https://mariotristan.github.io/performancemonitor/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "Performance Monitor.app"

  zap trash: [
    "~/Library/Application Support/PerformanceApp",
    "~/Library/Preferences/com.performancemonitor.plist",
  ]

  caveats do
    <<~EOS
      Performance Monitor is ad-hoc signed (no Apple Developer ID) and is
      not notarised by Apple. On first launch, right-click
      "Performance Monitor.app" in /Applications, choose "Open", and confirm
      the dialog. This is only needed once.
    EOS
  end
end
