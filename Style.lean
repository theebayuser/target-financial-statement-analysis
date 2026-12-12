import VersoSlides

open VersoSlides Verso Output Html

-- `include_str` works only in a library module, not in `Main.lean`.
-- A new CSS or JS file also needs an `input_file` entry and a `needs` entry in `lakefile.toml`.

def baseCss : CssFile where
  filename := "base.css"
  contents := ⟨include_str "base.css"⟩

def themeCss : CssFile where
  filename := "theme.css"
  contents := ⟨include_str "theme.css"⟩

def deckJs : Html := Lean.Html.raw ("<script>" ++ (include_str "deck.js") ++ "</script>")

def deckConfig : Config where
  theme := "white"
  transition := "fade"
  width := 1280
  height := 720
  margin := 0
  center := false
  controls := false
  progress := false
  extraCss := #[baseCss, themeCss]
  extraHead := #[deckJs]
  outputDir := "_slides"
