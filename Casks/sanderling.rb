cask "sanderling" do
  version "0.1.0-preview.30"
  sha256 "7b11eefcb82a947d5daec4ec26d49d5129addbff0748f66ece28779165b407e6"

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
