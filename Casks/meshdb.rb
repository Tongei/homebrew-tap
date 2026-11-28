cask "meshdb" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.1"
  sha256 arm:   "be94af274556ea48c4cd7e4a06313c2f80228d4d7508dff42a2d0b963fbee503",
         intel: "4e4b4d9311b42b949ac1514b61ddcdcbfd85f4a098ca8297f9ee178cb1493e8c"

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
