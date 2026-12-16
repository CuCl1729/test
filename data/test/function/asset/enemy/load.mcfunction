#> test:asset/enemy/load
# 定義から、test:asset/enemy/summon が読む storage test: enemy(Tags・名前・data)と #enemy のスコアを作る。
# HP・MP は最大値と同じで始まる。被ダメージ増加率・与ダメージ倍率は100、貫通・デバフは0で固定。
# 名前の前に「Lv.N 」を付け、レベル2以上なら HP・MP・攻撃・防御・経験値をレベルの割合で増やす(test:asset/enemy/grow)
# @input
#   macro {id, level}
#       敵のid(asset.enemy.<id>。スプレッドシートの「敵」タブから生成) / レベル(1〜100)
# @within function test:asset/enemy/spawn

data remove storage test: enemy
$data modify storage test: enemy.Tags set value ["$(id)"]
# 出すエンティティ(シートの「見た目」。無ければアーマースタンド)
data modify storage test: enemy.id set value "minecraft:armor_stand"
$execute if data storage test: asset.enemy.$(id).entity run data modify storage test: enemy.id set from storage test: asset.enemy.$(id).entity
$execute if data storage test: asset.enemy.$(id).name run data modify storage test: enemy.name set value [{text:"Lv.$(level) "}]
$execute if data storage test: asset.enemy.$(id).name run data modify storage test: enemy.name append from storage test: asset.enemy.$(id).name
$scoreboard players set #enemy test.enemy.level $(level)
$data modify storage test: enemy.data set from storage test: asset.enemy.$(id).data

$execute store result score #enemy test.status.hp_max.hi run data get storage test: asset.enemy.$(id).stats.hp.hi
$execute store result score #enemy test.status.hp_max.lo run data get storage test: asset.enemy.$(id).stats.hp.lo
scoreboard players operation #enemy test.status.hp.hi = #enemy test.status.hp_max.hi
scoreboard players operation #enemy test.status.hp.lo = #enemy test.status.hp_max.lo
$execute store result score #enemy test.status.mp_max.hi run data get storage test: asset.enemy.$(id).stats.mp.hi
$execute store result score #enemy test.status.mp_max.lo run data get storage test: asset.enemy.$(id).stats.mp.lo
scoreboard players operation #enemy test.status.mp.hi = #enemy test.status.mp_max.hi
scoreboard players operation #enemy test.status.mp.lo = #enemy test.status.mp_max.lo
$execute store result score #enemy test.status.atk.hi run data get storage test: asset.enemy.$(id).stats.atk.hi
$execute store result score #enemy test.status.atk.lo run data get storage test: asset.enemy.$(id).stats.atk.lo
$execute store result score #enemy test.status.def.hi run data get storage test: asset.enemy.$(id).stats.def.hi
$execute store result score #enemy test.status.def.lo run data get storage test: asset.enemy.$(id).stats.def.lo
$execute store result score #enemy test.def.coefficient run data get storage test: asset.enemy.$(id).stats.coef
$execute store result score #enemy test.status.crit_rate run data get storage test: asset.enemy.$(id).stats.crit_rate
$execute store result score #enemy test.status.crit_damage run data get storage test: asset.enemy.$(id).stats.crit_damage
$execute store result score #enemy test.status.exp run data get storage test: asset.enemy.$(id).stats.exp
$execute store result score #enemy test.vanilla_exp run data get storage test: asset.enemy.$(id).stats.vexp
scoreboard players set #enemy test.status.divergence 0
scoreboard players set #enemy test.status.effect_damage 0
scoreboard players set #enemy test.status.magic_efficiency 0
scoreboard players set #enemy test.def.debuff 0
scoreboard players set #enemy test.def.pene 0
$scoreboard players set #enemy_lv test.temporary $(level)
$execute if score #enemy_lv test.temporary matches 2.. run function test:asset/enemy/grow {id:"$(id)"}

$execute store result score #enemy test.physics_resist run data get storage test: asset.enemy.$(id).resist.physics
$execute store result score #enemy test.fire_resist run data get storage test: asset.enemy.$(id).resist.fire
$execute store result score #enemy test.water_resist run data get storage test: asset.enemy.$(id).resist.water
$execute store result score #enemy test.wood_resist run data get storage test: asset.enemy.$(id).resist.wood
$execute store result score #enemy test.metal_resist run data get storage test: asset.enemy.$(id).resist.metal
$execute store result score #enemy test.earth_resist run data get storage test: asset.enemy.$(id).resist.earth

scoreboard players set #enemy test.fire_damage_inc.bonus 100
scoreboard players set #enemy test.water_damage_inc.bonus 100
scoreboard players set #enemy test.wood_damage_inc.bonus 100
scoreboard players set #enemy test.metal_damage_inc.bonus 100
scoreboard players set #enemy test.earth_damage_inc.bonus 100
scoreboard players set #enemy test.physics_damage_inc.bonus 100

scoreboard players set #enemy test.fire_damage.bonus 100
scoreboard players set #enemy test.water_damage.bonus 100
scoreboard players set #enemy test.wood_damage.bonus 100
scoreboard players set #enemy test.metal_damage.bonus 100
scoreboard players set #enemy test.earth_damage.bonus 100
scoreboard players set #enemy test.physics_damage.bonus 100

scoreboard players set #enemy test.fire_resist.pene 0
scoreboard players set #enemy test.water_resist.pene 0
scoreboard players set #enemy test.wood_resist.pene 0
scoreboard players set #enemy test.metal_resist.pene 0
scoreboard players set #enemy test.earth_resist.pene 0
scoreboard players set #enemy test.physics_resist.pene 0
