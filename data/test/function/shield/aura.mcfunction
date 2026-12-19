#> test:shield/aura
# 聖騎士の加護(test:job/skill/passive/shield_aura)の上がり分 test.aura.<ステータス> を、@s のシールドから求め直す。
# 掛ける人: 戦闘中なら同じ戦闘の人、それ以外は aura_radius 以内で戦闘中でない人(何人いても一番大きい値)。
# 上がり分 = 掛ける人の値 × min(シールド ÷ 最大HP, aura_cap%)。変わったステータスだけ作り直す(test:status/passive が足す)
# @context プレイヤー(その位置で)
# @input
#   macro {aura_radius, aura_cap}
# @within function test:tick
execute unless score @s test.aura.crit_damage matches -2147483648.. run scoreboard players set @s test.aura.crit_damage 0
execute unless score @s test.aura.effect_damage matches -2147483648.. run scoreboard players set @s test.aura.effect_damage 0
execute if score @s test.aura.crit_damage matches 0 if score @s test.aura.effect_damage matches 0 unless score @s test.status.shield.hi matches 1.. unless score @s test.status.shield.lo matches 1.. run return 0

scoreboard players set #au_cd test.temporary 0
scoreboard players set #au_ed test.temporary 0
scoreboard players set #au_bid test.temporary 0
scoreboard players operation #au_bid test.temporary = @s test.battle.id
execute if score #au_bid test.temporary matches 1.. as @a[tag=job_aura] if score @s test.battle.id = #au_bid test.temporary run function test:shield/aura_take
$execute unless score #au_bid test.temporary matches 1.. as @a[tag=job_aura,distance=..$(aura_radius)] unless score @s test.battle.id matches 1.. run function test:shield/aura_take

# シールド ÷ 最大HP を%で(上限 aura_cap)
scoreboard players set #hp_ratio test.temporary 0
scoreboard players operation #hp_c test.big.hi = @s test.status.shield.hi
scoreboard players operation #hp_c test.big.lo = @s test.status.shield.lo
scoreboard players operation #hp_m test.big.hi = @s test.status.hp_max.hi
scoreboard players operation #hp_m test.big.lo = @s test.status.hp_max.lo
scoreboard players set #hp_digits test.temporary 2
execute if score @s test.status.shield.hi matches 1.. run function test:status/ratio
execute if score @s test.status.shield.hi matches 0 if score @s test.status.shield.lo matches 1.. run function test:status/ratio
$execute if score #hp_ratio test.temporary matches $(aura_cap).. run scoreboard players set #hp_ratio test.temporary $(aura_cap)

scoreboard players operation #au_cd test.temporary *= #hp_ratio test.temporary
scoreboard players operation #au_cd test.temporary /= #100 test.constant
scoreboard players operation #au_ed test.temporary *= #hp_ratio test.temporary
scoreboard players operation #au_ed test.temporary /= #100 test.constant

execute unless score @s test.aura.crit_damage = #au_cd test.temporary run function test:shield/aura_set {status:"crit_damage",v:"#au_cd"}
execute unless score @s test.aura.effect_damage = #au_ed test.temporary run function test:shield/aura_set {status:"effect_damage",v:"#au_ed"}
