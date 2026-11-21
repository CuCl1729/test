#> test:enchant/weapon_action
# 武器の技(storage test: magic.player。test:action/weapon/use が武器から組んだもの)に、武器のエンチャント
# (attack.player.test.ench)の範囲・射程・MP と命中時の効果を、魔法アイテムと同じやり方で入れる(つないだ後の段も)。
# 技の状態は使うたびに武器から作り直すので、ここで書き換えても武器には残らない。威力は test:attack/prepare_damage が掛けてある
# @within
#   function test:action/weapon/use
#   function test:battle/action/weapon_skill/fire
data remove storage test: ench_work
data modify storage test: ench_work.sum set from storage test: attack.player.test.ench
data modify storage test: ench_work.sum.dmg set value 0
data modify storage test: ench_work.st set from storage test: magic.player
function test:enchant/bake_stage
data modify storage test: ench_work.chain_out set value []
execute if data storage test: magic.player.chain[0] run data modify storage test: ench_work.chain_in set from storage test: magic.player.chain
data modify storage test: ench_work.top set from storage test: ench_work.st
function test:enchant/bake_chain_loop
data modify storage test: ench_work.st set from storage test: ench_work.top
execute if data storage test: ench_work.st.chain[0] run data modify storage test: ench_work.st.chain set from storage test: ench_work.chain_out
execute if data storage test: ench_work.st.cost run function test:enchant/bake_mp {key:"cost"}
data modify storage test: magic.player set from storage test: ench_work.st
data remove storage test: ench_work
