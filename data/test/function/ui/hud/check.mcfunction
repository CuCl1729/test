#> test:ui/hud/check
# 1つの宣言の値と、隠すかどうか(sig = [隠す, 値…])を集め、前と違えば文字を作り直す
# @context プレイヤー(oh_my_dat はこのプレイヤーを指していること)
# @input
#   macro {id, kind, stat, max, color, icon, hide, frame}
#       HUD の宣言(使わないものは "")
# @within function test:ui/hud/each
$data modify storage test: hud_work.frame set value "$(frame)"
$function test:ui/hud/sig_$(kind) {stat:"$(stat)",max:"$(max)"}
$execute store result storage test: hud_work.sig[0] int 1 run function test:ui/hud/hide/$(hide)
$execute store success score #hud_c test.temporary run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.hud.sig.$(id) set from storage test: hud_work.sig
execute if score #hud_c test.temporary matches 0 run return 0
scoreboard players set #hud_chg test.temporary 1
execute store result score #hud_h test.temporary run data get storage test: hud_work.sig[0]
$execute if score #hud_h test.temporary matches 1 run return run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.hud.part.$(id) set value []
$function test:ui/hud/render_$(kind) with storage test: hud_work.list[0]
