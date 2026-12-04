cask "supersample" do
  version "1.0.3"
  sha256 "01b66bb15ed305f4962ad3f39504a85d6b77e7c63b49c0304fed724498f19799"

  url "https://downloads.supersample.dev/#{version}/SuperSample-#{version.dots_to_hyphens}-MacOS.pkg"
  name "SuperSample"
  desc "Preview the audio file selected in Finder by pressing Space"
  homepage "https://supersampleapp.com/"

  livecheck do
    url "https://downloads.supersample.dev/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: ">= :catalina"

  pkg "SuperSample-#{version.dots_to_hyphens}-MacOS.pkg"

  uninstall quit:    "com.syncaudio.supersample",
            pkgutil: "com.syncaudio.pkg.app"

  zap trash: "~/Library/Application Support/Sync Audio/SuperSample"
end
