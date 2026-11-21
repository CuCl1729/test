#> test:battle/action/weapon_skill/list
# 手番の武器(battle_marker の data.turn.actor_weapon.item)の右クリックの技を、
# スキルの一覧に出す形 data.turn.wa = [{label, action?, legacy?, multiplier, cost, angle}] にする。
# 鍛冶台を通っていない武器は1つ目の技(test.weapon_action と weapon[] の aoe_*)だけ、技の状態を持たない古い武器は
# 昔の範囲攻撃(legacy)として1つにする(test:action/weapon/use と同じ読み方)。戦闘で使えない技(battle:0b)は出さない
# @context 手番のプレイヤー
# @within function test:battle/action/skill_list/build
data modify storage test: battle_ws set value {in:[],out:[],num:[],n:{aoe:0,projectile:0,self:0}}
data modify storage test: battle_ws.item set from entity @n[tag=battle_marker,distance=..64] data.turn.actor_weapon.item
execute if data storage test: battle_ws.item.test.weapon_actions[0] run data modify storage test: battle_ws.in set from storage test: battle_ws.item.test.weapon_actions
execute unless data storage test: battle_ws.item.test.weapon_actions[0] if data storage test: battle_ws.item.test.weapon_action.status run function test:battle/action/weapon_skill/list_first
execute unless data storage test: battle_ws.item.test.weapon_actions[0] unless data storage test: battle_ws.item.test.weapon_action.status if data storage test: battle_ws.item.test{aoe_attack:1b} run function test:battle/action/weapon_skill/list_legacy
function test:battle/action/weapon_skill/list_loop
data modify storage test: battle_ws.num set value []
function test:battle/action/weapon_skill/list_number
data modify entity @n[tag=battle_marker,distance=..64] data.turn.wa set from storage test: battle_ws.num
data remove storage test: battle_ws
