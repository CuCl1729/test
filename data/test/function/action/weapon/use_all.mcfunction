#> test:action/weapon/use_all
# 武器の右クリックの技を全部使う。1つ目は今までどおり(test.weapon_action と weapon[] の aoe_*)、
# 2つ目以降(鍛冶台で足した技。test.weapon_actions[1..])は、1つずつ同じ test:action/weapon/use で使う。
# 技ごとに武器から準備し直すので、範囲攻撃の倍率は技ごとに掛かる
# ターン制の戦闘中は右クリックの技を出さず、MPも払わない(戦闘では「スキル」の一覧から選ぶ)
# @context 右クリックした人
# @within function test:trigger/right_click/mainhand
execute if score @s test.battle.id matches 1.. run return run execute store success score @s test.ui.bar_shown run title @s actionbar {text:"戦闘中は使えない",color:"gray"}
data remove storage test: weapon_use
function test:action/weapon/use
execute unless data storage test: attack.player.test.weapon_actions[1] run return 0
data modify storage test: weapon_use.q set from storage test: attack.player.test.weapon_actions
data remove storage test: weapon_use.q[0]
function test:action/weapon/use_more
data remove storage test: weapon_use
