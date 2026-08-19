cask "font-dm-mono-nerd" do
  version :latest
  sha256 :no_check

  url "https://github.com/kirkdave/homebrew-custom-formulas.git",
      verified:  "github.com/kirkdave/homebrew-custom-formulas",
      branch:    "main",
      only_path: "fonts/dm-mono-nerd"
  name "DM Mono Nerd"
  homepage "https://fonts.google.com/specimen/DM+Mono"

  font "DM-Mono-Italic-Nerd-Font-Complete.ttf"
  font "DM-Mono-Light-Italic-Nerd-Font-Complete.ttf"
  font "DM-Mono-Light-Nerd-Font-Complete.ttf"
  font "DM-Mono-Medium-Italic-Nerd-Font-Complete.ttf"
  font "DM-Mono-Medium-Nerd-Font-Complete.ttf"
  font "DM-Mono-Regular-Nerd-Font-Complete.ttf"

  # No zap stanza required
end
