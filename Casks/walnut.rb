cask "walnut" do
  version "1.1"
  sha256 "64914363da4035aa56d0a762e5a08501e96af20ecf57ac78191c662358be54c7"

  url "https://github.com/tayyab-ash/walnut/releases/download/v#{version}/Walnut-#{version}.pkg"
  name "Walnut"
  desc "Opens and creates archives such as ZIP, 7z and RAR"
  homepage "https://walnutmac.tayyabx.com/"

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
