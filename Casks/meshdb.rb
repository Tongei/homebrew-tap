cask "meshdb" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.0"
  sha256 arm:   "<ARM64_DMG_SHA256>",
         intel: "<X64_DMG_SHA256>"

  url "https://github.com/Tongei/homebrew-tap/releases/download/v#{version}/MeshDB_#{version}_#{arch}.dmg"
  name "MeshDB"
  desc "Polyglot Desktop Database Manager for SQL and NoSQL"
  homepage "https://github.com/Tongei/mesh-db"

  app "MeshDB.app"

  zap trash: [
    "~/Library/Application Support/com.meshdb.desktop",
    "~/Library/Preferences/com.meshdb.desktop.plist",
  ]
end
