cask "nuvio" do
  arch arm:   "arm64",
       intel: "x86_64"

  version "0.1.41-alpha"
  sha256 arm:   "df500cfef1e22311ac2e4550c1ced3d46d85c3b2e8744f3deed5e79fec7cdb11",
         intel: "cc1c7c6a18654897046c25b7d5fcccd3528a7f8c90c4d6fc5044a3d4bb74e14b"

  url "https://github.com/NuvioMedia/NuvioDesktop/releases/download/#{version}/Nuvio-macOS-#{arch}-#{version}.dmg"
  name "Nuvio"
  desc "Watch your library, anywhere"
  homepage "https://nuvio.tv/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-[0-9A-Za-z]+(?:[.-][0-9A-Za-z]+)*)?)$/i)

    strategy :github_releases do |json, regex|
      json.filter_map do |release|
        next if release["draft"]

        match = release["tag_name"]&.match(regex)
        match[1] if match
      end
    end
  end

  depends_on :macos

  app "Nuvio.app"
end
