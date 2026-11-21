#> test:battle/action/skill_cast/magic_hit
# 詠唱者は一時タグbattle_casterで参照する。
# 範囲魔法で複数体を同時にループ処理する場合でも、対象ごとに個別のダメージ計算・メッセージ表示を行う
# @context ダメージを受ける対象(1体)
# @within
#   function test:battle/action/skill_cast/apply_aoe
#   function test:battle/ui/skill_cast_dispatch

# 魔法のルートは会心が出ない仕様(剣・職業スキルだけ会心がある)。武器の技(武器のルート、#battle_route 1)は
# 武器の会心率・会心ダメージのまま(test:battle/action/skill_cast/prepare_damage が武器の控えから入れてある)
execute unless score #battle_route test.temporary matches 1 run scoreboard players set #damage test.status.crit_rate 0
function test:damage/

scoreboard players set #total_damage test.temporary 0
scoreboard players operation #total_damage test.temporary += #victim test.physics_damage
scoreboard players operation #total_damage test.temporary += #victim test.fire_damage
scoreboard players operation #total_damage test.temporary += #victim test.water_damage
scoreboard players operation #total_damage test.temporary += #victim test.wood_damage
scoreboard players operation #total_damage test.temporary += #victim test.metal_damage
scoreboard players operation #total_damage test.temporary += #victim test.earth_damage
scoreboard players operation #total_damage test.temporary /= #100 test.constant

tellraw @a[distance=..64] ["",{selector:"@e[tag=battle_caster,limit=1]"},{text:" の魔法！ ",color:light_purple},{selector:"@s"},{text:" に",color:gray},{score:{name:"#total_damage",objective:"test.temporary"},color:light_purple},{text:"ダメージ！",color:gray}]

execute if entity @s[tag=enemy,scores={test.status.hp=..0}] run tellraw @a[distance=..64] ["",{selector:"@s"},{text:"を倒した！",color:gold}]

# 武器の技は、武器の命中時のバフと防具の attack_hit も通常攻撃と同じく出す(攻撃した人は battle_attacker)
execute if score #battle_route test.temporary matches 1 run function test:battle/action/attack_hit_buff

# エンチャントの命中時の効果(防具の枠の魔法・武器の技。付与者の場面は apply_projectile / apply_aoe が開く)
execute if data storage test: buff_from.ench run function test:enchant/hit
