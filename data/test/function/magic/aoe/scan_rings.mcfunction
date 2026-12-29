#> test:magic/aoe/scan_rings
# 円周処理が参照する中心を実行位置へ固定する。
# @context 範囲の中心に置いた一時マーカー
# @within
#   function test:altar/draw
#   function test:magic/aoe/scan
#   function test:magic/field/draw
function test:magic/aoe/ring_loop
kill @s
