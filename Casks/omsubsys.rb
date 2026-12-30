cask "omsubsys" do
  version "0.1.0"
  sha256 "822677a9f8786f8760c83b651e03058662707a242de4928a4b452d871ffeaeee"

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
