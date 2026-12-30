# typed: strict
# frozen_string_literal: true

cask "passcraft" do
  version "1.1.2"
  sha256 "b2c1b76540df9b7cd7712594bd5503f6622e9b3b44a6e8f2739f928ccd8fb2c0"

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
