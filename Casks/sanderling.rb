cask "sanderling" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0-preview.31"
  sha256 arm:   "c15ba7eebdf80a6162e6c8121e23de45baa33da7eb0270dd08fbb4a36db78845",
         intel: "938b2601e9f48a15f4ebbd08107405f85ed6eb11347e895de53b6a84ac2da29d"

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
