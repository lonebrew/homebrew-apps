cask "nuvio" do
  arch arm:   "arm64",
       intel: "x86_64"

  version "0.1.44-beta"
  sha256 arm:   "b2b1481dfd2b413d9586e7b09799e15c167adefe62794cf31f6d40341a57040a",
         intel: "2dc99bdff8ce2669fa7ba8b8cf891ec619a76ef45861195ba3700357e979e680"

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
