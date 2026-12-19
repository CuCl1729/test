#> test:ui/hud/char
# hud_work.part の最後の部品に、文字 c の HUD の字を入れる(表にない文字は空のまま)
# @input
#   macro {c}
#       1文字(数字・, . / -)
# @within
#   function test:ui/hud/digits_left
#   function test:ui/hud/digits_right
$data modify storage test: hud_work.part[-1].text set from storage test: asset.hud_glyph.ch."$(c)"
