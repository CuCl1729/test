#> test:battle/action/weapon_skill/fire
# 技に入っている魔法(属性・効果)を、戦闘の魔法の仕組み(skill_cast/apply_*)で使う。
# ダメージは武器のルート: 手番の武器で準備した6属性(物理を含む)×その技の倍率を控え(magic.player.data.action)にし、
# 会心も出る(test:battle/action/skill_cast/route_weapon)。MPはその技の値(エンチャントの MP節約 込み。反動などは掛けない)。
# 戦闘はつなぎを使わないので1段目だけ。足りなければ手番を使わずに選び直す
# @context 手番のプレイヤー
# @input
#   macro {i}
#       武器の技
# @within
#   function test:battle/action/weapon_skill/cast
#   function test:battle/action/weapon_skill/resolve
data remove entity @n[tag=battle_marker,distance=..64] data.turn.pending_weapon
$data modify storage test: battle_wf set from entity @n[tag=battle_marker,distance=..64] data.turn.wa[$(i)]

# 武器(手番の控え)を、この技の倍率・角度・MPにして準備する
data modify storage test: attack.player set from entity @n[tag=battle_marker,distance=..64] data.turn.actor_weapon.item
execute unless data storage test: attack.player.weapon run data modify storage test: attack.player.weapon set value []
data remove storage test: attack.player.weapon[{type:"aoe_angle"}]
data remove storage test: attack.player.weapon[{type:"aoe_multiplier"}]
data remove storage test: attack.player.weapon[{type:"aoe_mp_cost"}]
data modify storage test: attack.player.weapon append value {type:"aoe_angle",value:0}
data modify storage test: attack.player.weapon[-1].value set from storage test: battle_wf.angle
data modify storage test: attack.player.weapon append value {type:"aoe_multiplier",value:0}
data modify storage test: attack.player.weapon[-1].value set from storage test: battle_wf.multiplier
data modify storage test: attack.player.weapon append value {type:"aoe_mp_cost",value:0}
data modify storage test: attack.player.weapon[-1].value set from storage test: battle_wf.cost
execute unless data storage test: attack.player.damage run data modify storage test: attack.player.damage set value {physics:{atk:100}}
function test:attack/prepare_damage
execute store result score #mp_p test.temporary run data get storage test: battle_wf.multiplier
function test:enchant/weapon_damage_one {type:"fire"}
function test:enchant/weapon_damage_one {type:"water"}
function test:enchant/weapon_damage_one {type:"wood"}
function test:enchant/weapon_damage_one {type:"metal"}
function test:enchant/weapon_damage_one {type:"earth"}
function test:enchant/weapon_damage_one {type:"physics"}

# 技の状態(1段目)。技の状態を持たない古い範囲攻撃は、右クリックと同じ扇の範囲
execute if data storage test: battle_wf.action.status run data modify storage test: magic.player set from storage test: battle_wf.action.status
execute unless data storage test: battle_wf.action.status run data modify storage test: magic.player set value {magic_type:"aoe",types:["aoe"],type_flags:{aoe:1b},aoe:{shape:"cone"},data:{}}
data remove storage test: magic.player.chain
data remove storage test: magic.player.uid
data modify storage test: magic.player.cost set from storage test: battle_wf.cost
execute if data storage test: attack.player.test.ench run function test:enchant/weapon_action
function test:action/weapon/snapshot
execute unless function test:magic/battle_allowed run return run function test:battle/action/skill_cast/refused

# MP
execute store result score #ws_cost test.temporary run data get storage test: magic.player.cost
scoreboard players operation #big_x test.temporary = #ws_cost test.temporary
execute store result score #skill_sufficient test.temporary run function test:status/mp/spend
execute if score #skill_sufficient test.temporary matches 0 run tellraw @s [{text:"MPが足りません",color:gray}]
execute if score #skill_sufficient test.temporary matches 0 run return run function test:battle/action/mp_short
data modify storage test: magic.player.prepaid set value 1b

# 撃つ(攻撃した人は battle_attacker。命中時の武器のバフと防具の attack_hit が通常攻撃と同じく出る)
tellraw @a[distance=..64] ["",{selector:"@s"},{text:" の",color:aqua},{storage:"test:",nbt:"battle_wf.label",color:aqua},{text:"！",color:aqua}]
tag @s add battle_attacker
execute if data storage test: magic.player.type_flags{self:1b} run function test:battle/action/skill_cast/apply_self
execute unless data storage test: magic.player.type_flags{self:1b} if data storage test: magic.player.type_flags{aoe:1b} run function test:battle/action/skill_cast/apply_aoe
execute unless data storage test: magic.player.type_flags{self:1b} unless data storage test: magic.player.type_flags{aoe:1b} run function test:battle/action/skill_cast/apply_projectile
tag @s remove battle_attacker
data remove storage test: battle_wf
function test:battle/target/clear
function test:battle/turn_end
