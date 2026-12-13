#> test:battle/action/skill_cast/prepare_damage
# 組み立て済みのmagic.playerから魔法ダメージを計算し、#damage系スコアへ載せる
# (投射・範囲どちらの詠唱でも使う共通処理)
# @context 詠唱者
# @within
#   function test:battle/action/skill_cast/apply_aoe
#   function test:battle/action/skill_cast/apply_projectile

# 魔法の与ダメ補正・神秘(effect_damage)もリアルタイムと同じ test:magic/prepare_damage で計算する
function test:magic/prepare_damage

# 防具のセット効果(magic_cast)。#damageへ写す前に詠唱者の属性ダメージをいじれる(リアルタイムのmagic/と同じ)
execute if entity @s[type=player] unless data storage test: magic.player.data.action{kind:"weapon"} run function test:equip/event {event:"magic_cast"}

scoreboard players set #damage test.physics_damage.hi 0
scoreboard players set #damage test.physics_damage.lo 0
scoreboard players operation #damage test.fire_damage.hi = @s test.fire_damage.hi
scoreboard players operation #damage test.fire_damage.lo = @s test.fire_damage.lo
scoreboard players operation #damage test.water_damage.hi = @s test.water_damage.hi
scoreboard players operation #damage test.water_damage.lo = @s test.water_damage.lo
scoreboard players operation #damage test.wood_damage.hi = @s test.wood_damage.hi
scoreboard players operation #damage test.wood_damage.lo = @s test.wood_damage.lo
scoreboard players operation #damage test.metal_damage.hi = @s test.metal_damage.hi
scoreboard players operation #damage test.metal_damage.lo = @s test.metal_damage.lo
scoreboard players operation #damage test.earth_damage.hi = @s test.earth_damage.hi
scoreboard players operation #damage test.earth_damage.lo = @s test.earth_damage.lo

scoreboard players set #damage test.def.pene 0
scoreboard players operation #damage test.def.pene = @s test.def.pene
scoreboard players set #damage test.fire_resist.pene 0
scoreboard players operation #damage test.fire_resist.pene = @s test.fire_resist.pene
scoreboard players set #damage test.water_resist.pene 0
scoreboard players operation #damage test.water_resist.pene = @s test.water_resist.pene
scoreboard players set #damage test.wood_resist.pene 0
scoreboard players operation #damage test.wood_resist.pene = @s test.wood_resist.pene
scoreboard players set #damage test.metal_resist.pene 0
scoreboard players operation #damage test.metal_resist.pene = @s test.metal_resist.pene
scoreboard players set #damage test.earth_resist.pene 0
scoreboard players operation #damage test.earth_resist.pene = @s test.earth_resist.pene

scoreboard players operation #damage test.status.crit_rate = @s test.status.crit_rate
scoreboard players operation #damage test.status.crit_damage = @s test.status.crit_damage
scoreboard players operation #damage test.status.crit_damage /= #100 test.constant

# ダメージのルート。武器の技(magic.player.data.action が武器の控え)は武器のルート: 物理ダメージを残し、
# 会心率・会心ダメージ・貫通は控え(test:action/weapon/snapshot)のものを使う。それ以外は魔法のルート(会心なし)
scoreboard players set #battle_route test.temporary 0
execute if data storage test: magic.player.data.action{kind:"weapon"} run function test:battle/action/skill_cast/route_weapon
