#> test:asset/enemy/summon
# @input
#   macro {id}
# バニラのモブは動かさず(動きはAIの関数が tp で受け持つ)、消えず、ドロップしない。アーマースタンドは知らない項目を無視する
# @within function test:asset/enemy/spawn
$summon $(id) ~ ~ ~ {Tags:[summoned],Invulnerable:1b,NoAI:1b,PersistenceRequired:1b,DeathLootTable:"test:empty"}
# 浮く敵(ヴェックス)は、攻撃の当たり判定(目の高さ)に入るよう1ブロック上に出す
execute as @n[tag=summoned,type=minecraft:vex] at @s run teleport @s ~ ~1 ~


data modify entity @n[tag=summoned] Tags append from storage test: enemy.Tags[]
data modify entity @n[tag=summoned] data set from storage test: enemy.data

# 名前(テキストコンポーネント。「Lv.N 」+ 定義の名前)を宣言していれば設定する(省略可。dummyは無名のまま)。
# 頭上には HP バー(test:status/hp_display_render)の1行目として出す。バニラの名前札はバーに隠れるので出さない
execute if data storage test: enemy.name run data modify entity @n[tag=summoned] CustomName set from storage test: enemy.name

scoreboard players operation @n[tag=summoned] test.status.atk.hi = #enemy test.status.atk.hi
scoreboard players operation @n[tag=summoned] test.status.atk.lo = #enemy test.status.atk.lo
scoreboard players operation @n[tag=summoned] test.status.crit_damage = #enemy test.status.crit_damage
scoreboard players operation @n[tag=summoned] test.status.crit_rate = #enemy test.status.crit_rate
scoreboard players operation @n[tag=summoned] test.status.def.hi = #enemy test.status.def.hi
scoreboard players operation @n[tag=summoned] test.status.def.lo = #enemy test.status.def.lo
scoreboard players operation @n[tag=summoned] test.status.divergence = #enemy test.status.divergence
scoreboard players operation @n[tag=summoned] test.status.effect_damage = #enemy test.status.effect_damage
scoreboard players operation @n[tag=summoned] test.status.hp_max.hi = #enemy test.status.hp_max.hi
scoreboard players operation @n[tag=summoned] test.status.hp_max.lo = #enemy test.status.hp_max.lo
scoreboard players operation @n[tag=summoned] test.status.hp.hi = #enemy test.status.hp.hi
scoreboard players operation @n[tag=summoned] test.status.hp.lo = #enemy test.status.hp.lo
execute as @n[tag=summoned] run function test:status/hp/sync
scoreboard players operation @n[tag=summoned] test.status.magic_efficiency = #enemy test.status.magic_efficiency
scoreboard players operation @n[tag=summoned] test.status.mp_max.hi = #enemy test.status.mp_max.hi
scoreboard players operation @n[tag=summoned] test.status.mp_max.lo = #enemy test.status.mp_max.lo
scoreboard players operation @n[tag=summoned] test.status.mp.hi = #enemy test.status.mp.hi
scoreboard players operation @n[tag=summoned] test.status.mp.lo = #enemy test.status.mp.lo
scoreboard players operation @n[tag=summoned] test.status.exp = #enemy test.status.exp
scoreboard players operation @n[tag=summoned] test.vanilla_exp = #enemy test.vanilla_exp
scoreboard players operation @n[tag=summoned] test.enemy.level = #enemy test.enemy.level
scoreboard players operation @n[tag=summoned] test.def.debuff = #enemy test.def.debuff
scoreboard players operation @n[tag=summoned] test.def.coefficient = #enemy test.def.coefficient
scoreboard players operation @n[tag=summoned] test.def.pene = #enemy test.def.pene

# 敵は装備からステータスを組み立て直す status/update を通らないため、
# バフ/デバフを乗せ降ろしする土台として基礎値をそのまま控えておく(test:status/compose が使う)
scoreboard players operation @n[tag=summoned] test.status.base.atk.hi = #enemy test.status.atk.hi
scoreboard players operation @n[tag=summoned] test.status.base.atk.lo = #enemy test.status.atk.lo
scoreboard players operation @n[tag=summoned] test.status.base.def.hi = #enemy test.status.def.hi
scoreboard players operation @n[tag=summoned] test.status.base.def.lo = #enemy test.status.def.lo
scoreboard players operation @n[tag=summoned] test.status.base.hp_max.hi = #enemy test.status.hp_max.hi
scoreboard players operation @n[tag=summoned] test.status.base.hp_max.lo = #enemy test.status.hp_max.lo
scoreboard players operation @n[tag=summoned] test.status.base.mp_max.hi = #enemy test.status.mp_max.hi
scoreboard players operation @n[tag=summoned] test.status.base.mp_max.lo = #enemy test.status.mp_max.lo
scoreboard players operation @n[tag=summoned] test.status.base.crit_rate = #enemy test.status.crit_rate
scoreboard players operation @n[tag=summoned] test.status.base.crit_damage = #enemy test.status.crit_damage
scoreboard players operation @n[tag=summoned] test.status.base.effect_damage = #enemy test.status.effect_damage
scoreboard players operation @n[tag=summoned] test.status.base.magic_efficiency = #enemy test.status.magic_efficiency
scoreboard players operation @n[tag=summoned] test.status.base.divergence = #enemy test.status.divergence

scoreboard players operation @n[tag=summoned] test.fire_resist = #enemy test.fire_resist
scoreboard players operation @n[tag=summoned] test.water_resist = #enemy test.water_resist
scoreboard players operation @n[tag=summoned] test.wood_resist = #enemy test.wood_resist
scoreboard players operation @n[tag=summoned] test.metal_resist = #enemy test.metal_resist
scoreboard players operation @n[tag=summoned] test.earth_resist = #enemy test.earth_resist
scoreboard players operation @n[tag=summoned] test.physics_resist = #enemy test.physics_resist

scoreboard players operation @n[tag=summoned] test.fire_damage_inc.bonus = #enemy test.fire_damage_inc.bonus
scoreboard players operation @n[tag=summoned] test.water_damage_inc.bonus = #enemy test.water_damage_inc.bonus
scoreboard players operation @n[tag=summoned] test.wood_damage_inc.bonus = #enemy test.wood_damage_inc.bonus
scoreboard players operation @n[tag=summoned] test.metal_damage_inc.bonus = #enemy test.metal_damage_inc.bonus
scoreboard players operation @n[tag=summoned] test.earth_damage_inc.bonus = #enemy test.earth_damage_inc.bonus
scoreboard players operation @n[tag=summoned] test.physics_damage_inc.bonus = #enemy test.physics_damage_inc.bonus

scoreboard players operation @n[tag=summoned] test.fire_damage.bonus = #enemy test.fire_damage.bonus
scoreboard players operation @n[tag=summoned] test.water_damage.bonus = #enemy test.water_damage.bonus
scoreboard players operation @n[tag=summoned] test.wood_damage.bonus = #enemy test.wood_damage.bonus
scoreboard players operation @n[tag=summoned] test.metal_damage.bonus = #enemy test.metal_damage.bonus
scoreboard players operation @n[tag=summoned] test.earth_damage.bonus = #enemy test.earth_damage.bonus
scoreboard players operation @n[tag=summoned] test.physics_damage.bonus = #enemy test.physics_damage.bonus

scoreboard players operation @n[tag=summoned] test.fire_resist.pene = #enemy test.fire_resist.pene
scoreboard players operation @n[tag=summoned] test.water_resist.pene = #enemy test.water_resist.pene
scoreboard players operation @n[tag=summoned] test.wood_resist.pene = #enemy test.wood_resist.pene
scoreboard players operation @n[tag=summoned] test.metal_resist.pene = #enemy test.metal_resist.pene
scoreboard players operation @n[tag=summoned] test.earth_resist.pene = #enemy test.earth_resist.pene
scoreboard players operation @n[tag=summoned] test.physics_resist.pene = #enemy test.physics_resist.pene

tag @n[tag=summoned] add enemy
# ボス(シートの「ボス」)はボスバーを出し(test:boss/)、逃げられない(test:battle/action/flee)
execute if data storage test: enemy.data.boss run tag @n[tag=summoned] add boss

# 頭上のHP表示をこの敵に騎乗させる(billboard:centerで向きの影響を受けず、translationで頭上へオフセット)
execute at @n[tag=summoned] run summon text_display ~ ~ ~ {Tags:[hp_display,hp_display_new],billboard:"center",transformation:{translation:[0.0f,0.3f,0.0f],scale:[1.0f,1.0f,1.0f],left_rotation:[0.0f,0.0f,0.0f,1.0f],right_rotation:[0.0f,0.0f,0.0f,1.0f]},text:{text:""},background:0}
ride @n[tag=hp_display_new] mount @n[tag=summoned]
tag @n[tag=hp_display_new] remove hp_display_new

tag @e[tag=summoned] remove summoned