cask "cliplet" do
  version "0.1.0"
  sha256 "7af44c15bd9c03164021c56117788ca5c913a499cb2288ca77b30849dc41f91c"

  url "https://github.com/baketnk/cliplet/releases/download/v#{version}/Cliplet-#{version}-arm64.zip"
  name "Cliplet"
  desc "Record a screen region as a size-limited MP4 or GIF"
  homepage "https://github.com/baketnk/cliplet"

  depends_on arch: :arm64
  depends_on macos: :sequoia
  depends_on formula: "ffmpeg"

  app "Cliplet.app"

  caveats <<~EOS
    Cliplet is ad-hoc signed, not notarized. macOS may require first-launch approval.
    See https://github.com/baketnk/cliplet for details and local build instructions.
  EOS
end
