#> test:ui/hud/join_one
# 宣言 id の部品(なければ何もしない)を test.hud.line に足す
# @context プレイヤー(oh_my_dat はこのプレイヤーを指していること)
# @input
#   macro {id, kind, stat, max, color, icon, hide}
#       HUD の宣言
# @within function test:ui/hud/join_each
$data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.hud.line append from storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.hud.part.$(id)[]
