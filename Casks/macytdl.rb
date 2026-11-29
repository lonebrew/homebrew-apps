cask "macytdl" do
  version "1.32.1"
  sha256 "6002cf6cc912e967aa18d50b3b8066c160044980a21f46c2c64526af52ef92e2"

  url "https://github.com/section83/MacYTDL/releases/download/#{version}/MacYTDL-v#{version}.dmg"
  name "macytdl"
  desc "GUI front-end for the YT-DLP video downloader"
  homepage "https://github.com/section83/MacYTDL/"

  depends_on :macos

  app "MacYTDL.app"

  zap trash: "~/Library/Preferences/MacYTDL"
end
