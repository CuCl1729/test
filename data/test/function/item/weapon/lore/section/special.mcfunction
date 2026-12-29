#> test:item/weapon/lore/section/special
# 特殊効果: 素材で付いた能力(範囲攻撃の核 → 右クリックの範囲攻撃、毒の牙など → 命中時のバフ付与)
# @within function test:item/weapon/lore/render

function test:item/weapon/lore/header {title:"特殊効果"}

# 右クリックの技は、一覧(鍛冶台で足したものを含む)があれば1つ1行、無ければ今までどおり weapon[] の値で1行
execute if data storage test: lore_work.data.test.weapon_actions[0] run function test:item/weapon/lore/special/actions
execute unless data storage test: lore_work.data.test.weapon_actions[0] if data storage test: lore_work.data.test{aoe_attack:1b} run function test:item/weapon/lore/special/aoe

data modify storage test: lore_work.buff_queue set value []
data modify storage test: lore_work.buff_queue set from storage test: lore_work.data.test.buff_on_hit
function test:item/weapon/lore/special/buff_loop

# 改造と特殊合成の効果
data modify storage test: lore_work.fx_q set value []
data modify storage test: lore_work.fx_q append from storage test: lore_work.data.test.ench.fx.stat[]
data modify storage test: lore_work.fx_q append from storage test: lore_work.data.test.ench.fx.hit[]
data modify storage test: lore_work.fx_q append from storage test: lore_work.data.test.ench.fx.crit[]
data modify storage test: lore_work.fx_q append from storage test: lore_work.data.test.ench.fx.kill[]
data modify storage test: lore_work.fx_q append from storage test: lore_work.data.test.ench.fx.hurt[]
data modify storage test: lore_work.fx_q append from storage test: lore_work.data.test.ench.fx.vs[]
data modify storage test: lore_work.fx_q append from storage test: lore_work.data.test.ench.fx.self[]
data modify storage test: lore_work.fx_q append from storage test: lore_work.data.test.ench.fx.shot[]
function test:item/weapon/lore/special/fx_loop
