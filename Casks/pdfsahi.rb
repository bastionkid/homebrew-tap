cask "pdfsahi" do
  version "0.31.2"
  sha256 "0e9f340b1926469c0d76aec445758a4b60c72291c667850bb849310d17d26833"

  url "https://pdfsahiapp.web.app/releases/PDFSahi-#{version}.dmg"
  name "PDFSahi"
  desc "Convert, merge, compress, edit, sign and unlock PDFs with nothing uploaded"
  homepage "https://pdfsahiapp.web.app/"

  livecheck do
    url "https://pdfsahiapp.web.app/releases/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "PDFSahi.app"

  zap trash: [
    "~/Library/Application Support/PDFSahi",
    "~/Library/Caches/com.bastionkid.pdfsahi",
    "~/Library/Caches/pdfsahi-ask-check",
    "~/Library/HTTPStorages/com.bastionkid.pdfsahi",
    "~/Library/Preferences/com.bastionkid.pdfsahi.plist",
  ]
end
