cask "walnut" do
  version "1.0"
  sha256 "54d6597d0327f70b0625216c1426c1669555fbf2f6fdbcfa2d691cb3e7235d4f"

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
