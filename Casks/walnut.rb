cask "walnut" do
  version "1.0"
  sha256 "9b9557273c0c58c7cca5d3400af3630e6b1678d9f499846ff843971970902c30"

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
