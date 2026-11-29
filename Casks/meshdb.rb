cask "meshdb" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.3"
  sha256 arm:   "0e21b5e55ad2440d8dc33285a8d643f292bb1d4cf6fa01720dbf8c8b606075b2",
         intel: "7778b62b6a4d46feffc92fe23e938268bd3c4a74506fef175e55a34531f47372"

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
