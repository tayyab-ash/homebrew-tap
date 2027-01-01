cask "swapfold" do
  version "1.0.1"
  sha256 "bab107bf38fbd7a0fe1a9c2ea5ed30fd377fd734bc3f9a1ab0e705699beb01e9"

  url "https://swapfold.tayyabx.com/SwapFold-#{version}.pkg"
  name "SwapFold"
  desc "Copies files between Android phones and the computer over USB"
  homepage "https://swapfold.tayyabx.com/"

  livecheck do
    url "https://swapfold.tayyabx.com/version.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :sonoma

  pkg "SwapFold-#{version}.pkg"

  uninstall quit:    "com.tayyabx.swapfold",
            pkgutil: "com.tayyabx.swapfold.pkg"

  zap trash: [
    "~/Library/Application Support/SwapFold",
    "~/Library/Caches/com.tayyabx.swapfold",
    "~/Library/Preferences/com.tayyabx.swapfold.plist",
    "~/Library/Saved Application State/com.tayyabx.swapfold.savedState",
  ]

  caveats "SwapFold isn't notarized by Apple."
end
