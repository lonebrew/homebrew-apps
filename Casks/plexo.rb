cask "plexo" do
  arch arm:   "arm",
       intel: "x"

  version "1.0.0"
  sha256 arm:   "c44ecbff55d6b6b905cda09320b1f8559a0016e976ef9a69d05f10174b2674ba",
         intel: "6dd30d7804c6120b63c28eed750f634e15dd4720123b781d78d7391b19f01099"

  url "https://github.com/anmolkapil/plexo/releases/download/v#{version}/plexo-#{version}-#{arch}64.dmg"
  name "Plexo"
  desc "Speed up downloads by combining multiple network connections in parallel"
  homepage "https://anmolkapil.github.io/plexo/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-rc\.\d+)?)$/i)
    strategy :github_releases do |json, regex|
      json.filter_map do |release|
        next if release["draft"]

        match = release["tag_name"]&.match(regex)
        match[1] if match
      end
    end
  end

  depends_on macos: :ventura

  app "Plexo.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.plexo.app.sfl*",
    "~/Library/Preferences/com.plexo.app.plist",
  ]
end
