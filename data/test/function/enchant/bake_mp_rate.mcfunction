#> test:enchant/bake_mp_rate
# ench_work.st.continuous.mp_per_second を × (100 − sum.mp) ÷ 100 にする(切り捨て)
# @within function test:enchant/bake_stage
execute store result score #mp_x test.temporary run data get storage test: ench_work.st.continuous.mp_per_second
scoreboard players set #mp_p test.temporary 100
execute store result score #en_v test.temporary run data get storage test: ench_work.sum.mp
scoreboard players operation #mp_p test.temporary -= #en_v test.temporary
function test:damage/mul_pct
execute store result storage test: ench_work.st.continuous.mp_per_second int 1 run scoreboard players get #mp_x test.temporary
