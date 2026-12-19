#> test:ui/hud/gauge_glyph
# hud_work.part の最後の部品に、色 color で n ドット塗ったゲージの文字を入れる
# @input
#   macro {color, n}
#       ゲージの色(hud.json の gauges)と塗り
# @within function test:ui/hud/render_gauge
$data modify storage test: hud_work.part[-1].text set from storage test: asset.hud_glyph.gauge.$(color)[$(n)]
