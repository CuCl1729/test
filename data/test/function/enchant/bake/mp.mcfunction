#> test:enchant/bake/mp
# × (100 − sum.mp) ÷ 100(切り捨て。もとが1以上なら1は残す)
# @input
#   macro {key}
#       ench_work.st の MP の値(cost / upkeep)
# @within
#   function test:enchant/craft/apply_magic
#   function test:enchant/weapon/action
$execute store result score #en_x test.temporary run data get storage test: ench_work.st.$(key)
scoreboard players operation #en_o test.temporary = #en_x test.temporary
scoreboard players set #mp_p test.temporary 100
execute store result score #en_v test.temporary run data get storage test: ench_work.sum.mp
scoreboard players operation #mp_p test.temporary -= #en_v test.temporary
scoreboard players operation #mp_x test.temporary = #en_x test.temporary
function test:damage/mul_pct
execute if score #en_o test.temporary matches 1.. if score #mp_x test.temporary matches ..0 run scoreboard players set #mp_x test.temporary 1
$execute store result storage test: ench_work.st.$(key) int 1 run scoreboard players get #mp_x test.temporary
