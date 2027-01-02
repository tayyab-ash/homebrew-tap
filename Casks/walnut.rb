cask "walnut" do
  version "1.0.1"
  sha256 "2bbe383138e436f35c6bed48733af0a084d9479bba0270f21839f4dc2c78c099"

  url "https://github.com/tayyab-ash/walnut/releases/download/v#{version}/Walnut-#{version}.pkg"
  name "Walnut"
  desc "Opens and creates archives such as ZIP, 7z and RAR"
  homepage "https://github.com/tayyab-ash/walnut"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  pkg "Walnut-#{version}.pkg"

  uninstall quit:    "com.tayyabx.walnut",
            pkgutil: "com.tayyabx.walnut.pkg"

  zap trash: [
    "~/Library/Application Scripts/com.tayyabx.walnut",
    "~/Library/Containers/com.tayyabx.walnut",
  ]

  caveats "Walnut isn't notarized by Apple."
end
