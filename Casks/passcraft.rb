# typed: strict
# frozen_string_literal: true

cask "passcraft" do
  version "1.1.1"
  sha256 "6b86e8a7f000b4d6437b8717787eedb7ab838627167992d70c368c49504ac402"

  url "https://github.com/philipparndt/homebrew-passcraft/releases/download/v#{version}/Passcraft-Desktop-#{version}.dmg"
  name "Passcraft Desktop"
  desc "Post-quantum password manager"
  homepage "https://github.com/philipparndt/passcraft-info"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Passcraft Desktop.app"

  uninstall quit: "de.rnd7.passcraft.desktop"

  # Never add ~/Library/Application Support/de.rnd7.passcraft.desktop here: it
  # holds the passwords, for some people the only copy.
  zap trash: "~/Library/Saved Application State/de.rnd7.passcraft.desktop.savedState"

  caveats <<~EOS
    Uninstalling keeps your vault, also with --zap. To delete it, use
    Settings in Passcraft before you uninstall.
  EOS
end
