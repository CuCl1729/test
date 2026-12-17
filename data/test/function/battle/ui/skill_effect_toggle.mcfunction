#> test:battle/ui/skill_effect_toggle
# 加算してmaxで割った余りを取ることで循環させる(max=2ならON/OFF、max=4なら0〜3の重ねがけ)
# @context 効果をトグルしたプレイヤー
# @input
#   macro {id}
#       切り替える効果id
#   macro {max}
#       循環させる段階数
# @within function test:battle/ui/skill_effect_toggle_loop

$execute if data storage test: asset.magic.effects[{id:"$(id)",battle:0b}] run return 0
function #oh_my_dat:please

scoreboard players set #select test.temporary 0
$execute store result score #select test.temporary run data get storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.magic.select.effect.$(id)

scoreboard players add #select test.temporary 1
$scoreboard players set #toggle_max test.temporary $(max)
scoreboard players operation #select test.temporary %= #toggle_max test.temporary

# 競合グループの要素を選んだら、同じグループのほかの要素の選択を外す
$execute if score #select test.temporary matches 1.. if data storage test: asset.magic.effects[{id:"$(id)"}].conflict run function test:battle/ui/skill_effect_conflict with storage test: asset.magic.effects[{id:"$(id)"}]
$execute store result storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.magic.select.effect.$(id) int 1 run scoreboard players get #select test.temporary
