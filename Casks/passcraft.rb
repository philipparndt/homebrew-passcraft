# typed: strict
# frozen_string_literal: true

cask "passcraft" do
  version "1.1.0"
  sha256 "b8be4b42f63ff659301c07f821fa6fa6d24b428c877269c8f03fac94863e28e9"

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
