cask "wharf" do
  version "0.2.0-beta.1"
  sha256 "5144b678931da01699a3259aa830fd674508f64c45adc3956ed0b0b0fe8b7cec"

  url "https://github.com/BoringInfraCo/wharf/releases/download/v#{version}/Wharf-#{version}-macOS-arm64.zip"
  name "Wharf"
  desc "Inspect local development servers from the menu bar"
  homepage "https://boringinfra.company/wharf"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Wharf.app"
  binary "#{appdir}/Wharf.app/Contents/MacOS/wharf"
end
