#> test:ui/hud/
# HUD(storage test: asset.hud の宣言。tools/icons/hud.json から生成)の値が変わったものだけ文字を作り直し、
# 1本にして oh_my_dat の test.hud.line に置く。値は test.hud.sig.<id> と比べる
# @context プレイヤー(oh_my_dat はこのプレイヤーを指していること)
# @within function test:ui/bar/
scoreboard players set #hud_chg test.temporary 0
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.hud.line run scoreboard players set #hud_chg test.temporary 1
data modify storage test: hud_work.list set from storage test: asset.hud
function test:ui/hud/each
execute if score #hud_chg test.temporary matches 1 run function test:ui/hud/join
