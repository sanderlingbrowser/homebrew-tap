cask "sanderling" do
  version "0.1.0-preview.28"
  sha256 "a0d6e4dfcacee53722783a8256c55b862adfc1b91ef93c25f8d9709286b4ac10"

  url "https://github.com/sanderlingbrowser/sanderling/releases/download/v#{version}/sanderling-#{version}-macos-arm64.dmg"
  name "Sanderling"
  desc "Web browser written in Rust"
  homepage "https://sanderlingbrowser.com/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-preview\.\d+)?)$/i)
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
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
