cask "font-modernline-personal" do
  version :latest
  sha256 :no_check

  url "https://github.com/kirkdave/homebrew-custom-formulas.git",
      verified:  "github.com/kirkdave/homebrew-custom-formulas",
      branch:    "main",
      only_path: "fonts/modernline-personal"
  name "Modernline"
  homepage "https://efstudiotype.com/modernline-handwritten-font/"

  font "modernline.otf"
  font "modernline-bold.otf"
  # No zap stanza required
end
