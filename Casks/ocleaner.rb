cask "ocleaner" do
  version "1.0.0"
  sha256 "d40bbc8e873b2b52eb947f174e3dfd59bd2f25c361b1c1b72a131411c54639b6"

  url "https://github.com/Kiennguyen08/ocleaner/releases/download/v#{version}/OCleaner-#{version}-arm64.dmg"
  name "OCleaner"
  desc "Lightweight menu bar cleaner for junk and developer caches"
  homepage "https://github.com/Kiennguyen08/ocleaner"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "OCleaner.app"

  uninstall quit: "dev.ocleaner.OCleaner"

  zap trash: [
    "~/Library/Logs/OCleaner",
    "~/Library/Preferences/dev.ocleaner.OCleaner.plist",
  ]

  caveats <<~EOS
    OCleaner is not notarized. On first launch, open it once, then click
    "Open Anyway" in System Settings > Privacy & Security.

    Grant Full Disk Access in System Settings > Privacy & Security >
    Full Disk Access to clean the Trash and read iOS backups.
  EOS
end
