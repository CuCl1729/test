#> test:smith/write
# storage test: smith.cd を1本目の武器(smith.a)の custom_data として storage test: loot.item に置き、説明文と名前のレベルを作り直す。
# 1つ目の右クリックの技は、今までの読み手(戦闘の剣の技・説明文の特殊効果・右クリック)のために
# test.weapon_action と weapon[] の aoe_* にも写す。命中時のバフ(test.buff_on_hit)は、特殊素材の記録とレベルから作り直す
# @within
#   function test:smith/fuse
#   function test:smith/modify
execute if data storage test: smith.cd.test.weapon_actions[0] run function test:smith/write/mirror
data remove storage test: smith.cd.test.buff_on_hit
data modify storage test: smith.q set from storage test: smith.cd.test.specials
function test:smith/write/hits_loop
# 改造と特殊合成の効果(test.ench.fx)も、同じ記録から作り直す
data remove storage test: smith.fx
data modify storage test: smith.q set from storage test: smith.cd.test.specials
function test:smith/write/fx_loop
execute if data storage test: smith.fx run function test:smith/write/fx
data modify storage test: loot.item set from storage test: smith.a
data modify storage test: loot.item.components."minecraft:custom_data" set from storage test: smith.cd
execute if data storage test: smith.cd.test.weapon_actions[0] run data modify storage test: loot.item.components."minecraft:consumable" set value {consume_seconds:100000,animation:none}
function test:item/weapon/lore/render
function test:item/weapon/level_up/set_name
