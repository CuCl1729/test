#> test:enchant/battle_mp
# 剣の技(ターン制)の #mp_cost test.job.work を、武器のエンチャントの MP消費−%(attack.player.test.ench.mp)で減らす
# (切り捨て。もとが1以上なら1は残す。魔法の焼き込みと同じ)
scoreboard players operation #en_o test.temporary = #mp_cost test.job.work
scoreboard players operation #mp_x test.temporary = #mp_cost test.job.work
scoreboard players set #mp_p test.temporary 100
execute store result score #en_v test.temporary run data get storage test: attack.player.test.ench.mp
scoreboard players operation #mp_p test.temporary -= #en_v test.temporary
function test:damage/mul_pct
execute if score #en_o test.temporary matches 1.. if score #mp_x test.temporary matches ..0 run scoreboard players set #mp_x test.temporary 1
scoreboard players operation #mp_cost test.job.work = #mp_x test.temporary
