#> test:ui/hud/render_number
# アイコンと値の数字(左詰め)を作り、oh_my_dat の test.hud.part.<id> に置く
# @context プレイヤー(oh_my_dat はこのプレイヤーを指していること)
# @input
#   macro {id, kind, stat, max, color, icon, hide}
#       HUD の宣言
# @within function test:ui/hud/check
data modify storage test: hud_work.part set value []
$data modify storage test: hud_work.part append from storage test: asset.hud_t.$(id).icon
$data modify storage test: hud_work.part[-1].text set from storage test: asset.hud_glyph.icon.$(icon)
$execute store result storage test: hud_work.n.v int 1 run scoreboard players get @s test.status.$(stat)
function test:ui/hud/int_text with storage test: hud_work.n
$data modify storage test: hud_work.slots set from storage test: asset.hud_t.$(id).d
function test:ui/hud/digits_left
$data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.hud.part.$(id) set from storage test: hud_work.part
