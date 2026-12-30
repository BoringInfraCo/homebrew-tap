cask "outpost" do
  version "0.1.3"
  sha256 "3ee5927607386f2c8d3424ea05f50cc0d0559779ff78919be063bdcb4317eadd"

  url "https://github.com/BoringInfraCo/outpost/releases/download/v#{version}/Outpost-#{version}-macOS.dmg"
  name "Outpost"
  desc "Local security and software inventory monitor for developer Macs"
  homepage "https://github.com/BoringInfraCo/outpost"

  depends_on macos: :sonoma

  app "Outpost.app"
  binary "#{appdir}/Outpost.app/Contents/MacOS/outpost"

  caveats <<~EOS
    Open Outpost from Applications and choose Settings → General → Start session daemon.
    The outpost command uses the daemon in the app.
    Use /Applications for background monitoring. Before upgrading or removing Outpost,
    disable background monitoring in Settings and quit Outpost.
  EOS
end
