cask "supersample" do
  version "1.0.5"
  sha256 "e286206294207bf4bb984117725ebee48f9c2538204138f9f224e7c0a391a451"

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
