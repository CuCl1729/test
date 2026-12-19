#> test:ui/hud/frame_glyph
# 内部。枠の文字を入れる
# @context プレイヤー
# @input
#   macro {n}
#       長さの段階(段数なら閉じた枠)
# @within function test:ui/hud/render_frame
$data modify storage test: hud_work.part[-1].text set from storage test: asset.hud_glyph.frame[$(n)]
