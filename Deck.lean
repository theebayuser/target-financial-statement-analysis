module

public import VersoSlides
public meta import VersoSlides
public meta import Verso.Doc.Elab

open Lean Verso Doc Elab ArgParse

/-! Shared slide commands for the decks in this project. -/

section
variable [Monad m] [MonadInfoTree m] [MonadResolveName m] [MonadEnv m] [MonadError m]
  [MonadLiftT CoreM m] [MonadLog m] [AddMessageContext m] [MonadOptions m]

public meta structure CardArgs where
  title : String
  tone : Option String := none

public meta instance : FromArgs CardArgs m where
  fromArgs := CardArgs.mk <$> .positional `title .string <*> .named `tone .string true

public meta structure BoxArgs where
  classes : List String

public meta instance : FromArgs BoxArgs m where
  fromArgs := BoxArgs.mk <$> .many (.positional `class .string)

public meta structure BarsArgs where
  x : String
  y : String

public meta instance : FromArgs BarsArgs m where
  fromArgs := BarsArgs.mk <$> .named `x .string false <*> .named `y .string false
end

meta def wrapIn (cls : String) (contents : Array Term) : DocElabM Term :=
  ``(Verso.Doc.Block.other (VersoSlides.BlockExt.wrap #[("class", $(quote cls))]) #[$contents,*])

meta def esc (s : String) : String :=
  ((s.replace "&" "&amp;").replace "<" "&lt;").replace ">" "&gt;"

meta def rawBlock (s : String) : DocElabM Term := do
  let html := Lean.Html.raw s
  ``(Verso.Doc.Block.other (VersoSlides.BlockExt.ofHtml $(quote html)) #[])

/-- `::::card "Title" (tone := "warm")`: a titled box, like a Beamer block. -/
@[directive]
public meta def card : DirectiveExpanderOf CardArgs
  | args, stxs => do
    let body ← stxs.mapM elabBlock
    let title ← rawBlock s!"<h3>{esc args.title}</h3>"
    wrapIn ("card" ++ (args.tone.map (" " ++ ·)).getD "") (#[title] ++ body)

/-- `:::box "a" "b"`: one `div` with these classes around all the child blocks. The built-in `:::class`
puts the classes on each child block and makes no `div`. -/
@[directive]
public meta def box : DirectiveExpanderOf BoxArgs
  | args, stxs => do wrapIn (" ".intercalate args.classes) (← stxs.mapM elabBlock)

/-- `:::columns`: each child block is one column. -/
@[directive]
public meta def columns : DirectiveExpanderOf Unit
  | (), stxs => do wrapIn "columns" (← stxs.mapM elabBlock)

/-- `:::column`: groups blocks into one column. -/
@[directive]
public meta def column : DirectiveExpanderOf Unit
  | (), stxs => do wrapIn "column" (← stxs.mapM elabBlock)

/-- `:::steps`: each list item is one step. The first item on a slide is visible at once. -/
@[directive]
public meta def steps : DirectiveExpanderOf Unit
  | (), stxs => do wrapIn "steps" (← stxs.mapM elabBlock)

/-- `:::flow`: paragraphs are box, arrow label, box, arrow label, box, ... -/
@[directive]
public meta def flow : DirectiveExpanderOf Unit
  | (), stxs => do wrapIn "flow" (← stxs.mapM elabBlock)

/-- `:::logos`: each paragraph is one image with its caption: `{image "images/a.png"}[alt] Name`. -/
@[directive]
public meta def logos : DirectiveExpanderOf Unit
  | (), stxs => do wrapIn "logos" (← stxs.mapM elabBlock)

/-- `:::photos`: each paragraph is one photo, cropped to the same size. -/
@[directive]
public meta def photos : DirectiveExpanderOf Unit
  | (), stxs => do wrapIn "photos" (← stxs.mapM elabBlock)

/-- A grouped bar chart from a small text table: the header names the series, and each later line is
`category, value, value, ...`. The build fails if a row does not match the header. -/
@[code_block]
public meta def bars : CodeBlockExpanderOf BarsArgs
  | args, str => do
    let cells (l : String) := (l.splitOn ",").map (·.trimAscii.copy)
    let lines := (str.getVersoCodeBlock.splitOn "\n").filter (!·.trimAscii.isEmpty)
    let header :: rows := lines.map cells | throwErrorAt str "expected a header line"
    let series := header.drop 1
    let data ← rows.mapM fun r => do
      unless r.length == header.length do throwErrorAt str "row '{r}' does not match the header"
      let vs ← (r.drop 1).mapM fun c => match c.toNat? with
        | some n => pure n
        | none => throwErrorAt str "'{c}' is not a number"
      pure (r.head!, vs)
    let top := (data.flatMap (·.2)).foldl max 1
    let tickMax := (top + 9) / 10 * 10
    let (w, h, left, base) := (680, 440, 60, 372)
    let plotH := 330
    let y (v : Nat) : Nat := base - v * plotH / tickMax
    let groupW := (w - left) / data.length
    let barW := (groupW - 28) / series.length
    let mut svg := s!"<svg class=\"bars\" viewBox=\"0 0 {w} {h}\" role=\"img\" aria-label=\"{esc args.y} by {esc args.x}\">"
    for t in List.range (tickMax / 10 + 1) do
      svg := svg ++ s!"<line class=\"grid\" x1=\"{left}\" x2=\"{w}\" y1=\"{y (t*10)}\" y2=\"{y (t*10)}\"/><text class=\"tick\" x=\"{left - 10}\" y=\"{y (t*10) + 6}\" text-anchor=\"end\">{t*10}</text>"
    for ((cat, vs), g) in data.zipIdx do
      let x0 := left + g * groupW + 14
      svg := svg ++ s!"<text class=\"tick\" x=\"{left + g * groupW + groupW / 2}\" y=\"{base + 26}\" text-anchor=\"middle\">{esc cat}</text>"
      for (v, i) in vs.zipIdx do
        let x := x0 + i * barW
        svg := svg ++ s!"<g class=\"s{i+1}\"><title>{esc (series[i]!)}, {esc cat}: {v}</title><rect x=\"{x + 1}\" y=\"{y v}\" width=\"{barW - 2}\" height=\"{base - y v}\"/><text class=\"value\" x=\"{x + barW / 2}\" y=\"{y v - 7}\" text-anchor=\"middle\">{v}</text></g>"
    svg := svg ++ s!"<text class=\"axis\" x=\"{(w + left) / 2}\" y=\"{base + 58}\" text-anchor=\"middle\">{esc args.x}</text><text class=\"axis\" transform=\"translate(16 {base - plotH / 2}) rotate(-90)\" text-anchor=\"middle\">{esc args.y}</text></svg>"
    let legend := String.join (series.zipIdx.map fun (s, i) => s!"<span class=\"s{i+1}\">{esc s}</span>")
    rawBlock s!"<figure class=\"chart\"><div class=\"legend\">{legend}</div>{svg}</figure>"

/-- `:::svg "figures/a.svg"`: an inline SVG file, so that it uses the fonts and colors of the deck. -/
public meta structure SvgArgs where
  path : String

public meta instance [Monad m] [MonadError m] [MonadLiftT CoreM m] : FromArgs SvgArgs m where
  fromArgs := SvgArgs.mk <$> .positional `path .string

@[directive]
public meta def svg : DirectiveExpanderOf SvgArgs
  | args, _ => do
    ``(Verso.Doc.Block.other (VersoSlides.BlockExt.ofHtml (Lean.Html.raw (include_str $(quote args.path)))) #[])

/-- A financial table. Cells are separated by `|`. The first character of a line gives its type:
`^` group header (an empty cell extends the group before it), `=` column header, `#` section name,
`*` total, `!` key row. The build fails if a row does not have the same number of cells as the header. -/
@[code_block]
public meta def sheet : CodeBlockExpanderOf Unit
  | (), str => do
    let lines := (str.getVersoCodeBlock.splitOn "\n").map (·.trimAscii.copy) |>.filter (!·.isEmpty)
    let cells (l : String) := (l.splitOn "|").map (·.trimAscii.copy)
    let some head := lines.find? (·.startsWith "=") | throwErrorAt str "expected a '=' header line"
    let n := (cells head).length
    let mut html := ""
    for l in lines do
      let kind := (l.take 1).copy
      let marked := ["^", "=", "#", "*", "!"].contains kind
      let body := if marked then (l.drop 1).copy else l
      let cs := cells body
      if kind == "#" then
        html := html ++ s!"<tr class=\"part\"><th colspan=\"{n}\">{esc body.trimAscii.copy}</th></tr>"
        continue
      unless cs.length == n do throwErrorAt str "row '{l}' has {cs.length} cells, expected {n}"
      let first := esc cs.head!
      if kind == "^" then
        let mut groups : List (String × Nat) := []
        for c in cs.drop 1 do
          match c, groups with
          | "", (g, k) :: rest => groups := (g, k + 1) :: rest
          | _, _ => groups := (c, 1) :: groups
        html := html ++ s!"<tr class=\"group\"><th>{first}</th>" ++
          String.join (groups.reverse.map fun (g, k) => s!"<th colspan=\"{k}\">{esc g}</th>") ++ "</tr>"
      else
        let cls := match kind with | "=" => "head" | "*" => "total" | "!" => "key" | _ => ""
        let tag := if kind == "=" then "th" else "td"
        html := html ++ s!"<tr class=\"{cls}\"><th>{first}</th>" ++
          String.join ((cs.drop 1).map fun c => s!"<{tag}>{esc c}</{tag}>") ++ "</tr>"
    rawBlock s!"<table class=\"sheet\">{html}</table>"
