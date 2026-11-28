cask "meshdb" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.2"
  sha256 arm:   "062230f3ed9cd39b3eda60ba84aad2b24a93dc483cec5313ac1f7bc6cb2a7293",
         intel: "c2d4a91b367e673d73f164eeceb4ac335312c17ee3ec55e899ebd20efb2fc582"

  url "https://github.com/Tongei/homebrew-tap/releases/download/v#{version}/MeshDB_#{version}_#{arch}.dmg"
  name "MeshDB"
  desc "Polyglot Desktop Database Manager for SQL and NoSQL"
  homepage "https://github.com/Tongei/mesh-db"

  app "MeshDB.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/MeshDB.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/com.meshdb.desktop",
    "~/Library/Preferences/com.meshdb.desktop.plist",
  ]
end
