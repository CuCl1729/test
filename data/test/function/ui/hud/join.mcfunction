#> test:ui/hud/join
# 宣言の順に部品をつないで oh_my_dat の test.hud.line にする(先頭は空の部品。後ろの部品が書式を継がないように)
# @context プレイヤー(oh_my_dat はこのプレイヤーを指していること)
# @within function test:ui/hud/
data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.hud.line set value [{text:""}]
data modify storage test: hud_work.list set from storage test: asset.hud
function test:ui/hud/join_each
