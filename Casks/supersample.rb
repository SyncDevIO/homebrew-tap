cask "supersample" do
  version "1.0.4"
  sha256 "d4b90ea0f8955d6b18197773174e7dad38f1d843cf50cdc7f481547af7ba0609"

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
