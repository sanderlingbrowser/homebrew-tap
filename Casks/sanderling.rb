cask "sanderling" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0-preview.33"
  sha256 arm:   "a582bc250e8d4e7491f5cc17bd39768d13ef8a4ea53a62c0738bce0290875220",
         intel: "5e2bcbddee79064f084e39df6bfb107f1b8975f9eb9b99a9851437a55294eb54"

  url "https://github.com/sanderlingbrowser/sanderling/releases/download/v#{version}/sanderling-#{version}-macos-#{arch}.dmg"
  name "Sanderling"
  desc "Web browser written in Rust"
  homepage "https://sanderlingbrowser.com/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-preview\.\d+)?)$/i)
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "Sanderling.app"

  uninstall quit: "com.sanderlingbrowser.Sanderling"

  zap trash: [
    "~/Library/Application Support/Sanderling",
    "~/Library/Saved Application State/com.sanderlingbrowser.Sanderling.savedState",
  ]

  caveats <<~EOS
    This is an early preview whose security nobody outside the project has reviewed.
    Do not use it for banking, passwords or anything private.
  EOS
end
