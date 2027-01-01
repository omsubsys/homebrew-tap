cask "omsubsys" do
  version "0.1.1"
  sha256 "ddc2f6558fae5e36b139522aa899f63ff7f35940ca18aad1c51bfc432ef454a0"

  url "https://github.com/omsubsys/omsubsys/releases/download/v#{version}/omsubsys-#{version}-macos.dmg"
  name "omsubsys"
  desc "Run Omarchy Linux apps in their own windows"
  homepage "https://github.com/omsubsys/omsubsys"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "omsubsys.app"

  caveats <<~EOS
    omsubsys needs macOS 14.4 or later.

    macOS blocks omsubsys the first time you open it. Open it once, then allow it
    under System Settings → Privacy & Security → Open Anyway.
  EOS
end
