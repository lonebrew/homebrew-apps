cask "okular" do
  arch arm: "arm64", intel: "x86_64"

  version "master-8348"
  sha256 arm:   "4bad97a20bf6a979bbf531e88f0127a1e23abb5e5e4b3ab354a712e7ebe73d48",
         intel: "cc552bbe75e841f69f3b5b21295127d9c5ecd752655bf2d408e2bb7e26631808"

  url "https://cdn.kde.org/ci-builds/graphics/okular/master/macos-#{arch}/okular-#{version}-macos-clang-#{arch}.dmg"
  name "KDE Connect"
  desc "Communication between all your devices. Phone, Text, Photos and more"
  homepage "https://kdeconnect.kde.org/"

  livecheck do
    url "https://cdn.kde.org/ci-builds/graphics/okular/master/macos-#{arch}/"
    regex(/href="okular-([a-z]+-\d+)-macos-clang-#{arch}\.dmg/i)
  end

  depends_on macos: :ventura

  app "okular.app"

  zap trash: [
    "~/Library/Preferences/okularpartrc",
    "~/Library/Preferences/okularrc",
  ]
end
