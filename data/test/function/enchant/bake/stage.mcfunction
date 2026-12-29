#> test:enchant/bake/stage
# ench_work.st(1つの段の status)に ench_work.sum を焼き込む
# 威力: 魔法の与ダメ補正(%)に足す(test:magic/prepare_damage が 100 + これ を掛ける)
# @within
#   function test:enchant/bake/chain_loop
#   function test:enchant/craft/apply_magic
#   function test:enchant/weapon/action
execute store result score #en_x test.temporary run data get storage test: ench_work.st.magic_damage_bonus
execute store result score #en_v test.temporary run data get storage test: ench_work.sum.dmg
scoreboard players operation #en_x test.temporary += #en_v test.temporary
execute store result storage test: ench_work.st.magic_damage_bonus int 1 run scoreboard players get #en_x test.temporary

# 範囲・射程(その段が持っているときだけ)
execute store result score #en_v test.temporary run data get storage test: ench_work.sum.radius
execute if data storage test: ench_work.st.aoe.radius store result score #en_x test.temporary run data get storage test: ench_work.st.aoe.radius
execute if data storage test: ench_work.st.aoe.radius store result storage test: ench_work.st.aoe.radius int 1 run scoreboard players operation #en_x test.temporary += #en_v test.temporary
execute store result score #en_v test.temporary run data get storage test: ench_work.sum.range
execute if data storage test: ench_work.st.projectile.range store result score #en_x test.temporary run data get storage test: ench_work.st.projectile.range
execute if data storage test: ench_work.st.projectile.range store result storage test: ench_work.st.projectile.range int 1 run scoreboard players operation #en_x test.temporary += #en_v test.temporary

# 押し続けるビームの毎秒のMP
execute if data storage test: ench_work.st.continuous.mp_per_second run function test:enchant/bake/mp_rate

# 当たったときの効果は data.ench に置く(弾・場・ビームは data を運ぶ)
execute unless data storage test: ench_work.st.data run data modify storage test: ench_work.st.data set value {}
data modify storage test: ench_work.st.data.ench set value {}
data modify storage test: ench_work.st.data.ench.buff set from storage test: ench_work.sum.buff
data modify storage test: ench_work.st.data.ench.extra set from storage test: ench_work.sum.extra
data modify storage test: ench_work.st.data.ench.heal set from storage test: ench_work.sum.heal
data modify storage test: ench_work.st.data.ench.targets set from storage test: ench_work.sum.targets
data modify storage test: ench_work.st.data.ench.rate set from storage test: ench_work.sum.rate
data modify storage test: ench_work.st.data.ench.fx set from storage test: ench_work.sum.fx
