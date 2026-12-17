#> test:job/skill/cd/check_at
# @context 使うプレイヤー
# @input
#   macro {job, id}
#       職業とスキル
# @within function test:job/skill/cd/check
scoreboard players set #cd_ready test.job.work 0
$execute if score @s test.battle.id matches 1.. store result score #cd_ready test.job.work run data get storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.cd_turn.$(job).$(id)
$execute unless score @s test.battle.id matches 1.. store result score #cd_ready test.job.work run data get storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.$(job).cd.$(id)
execute if score @s test.battle.id matches 1.. run scoreboard players operation #cd_now test.job.work = @s test.job.turns
execute unless score @s test.battle.id matches 1.. store result score #cd_now test.job.work run time query gametime
execute if score #cd_ready test.job.work <= #cd_now test.job.work run return 1
scoreboard players operation #cd_ready test.job.work -= #cd_now test.job.work
execute if score @s test.battle.id matches 1.. run tellraw @s [{text:"あと",color:gray},{score:{name:"#cd_ready",objective:"test.job.work"}},"ターン"]
execute if score @s test.battle.id matches 1.. run return 0
scoreboard players add #cd_ready test.job.work 19
scoreboard players operation #cd_ready test.job.work /= #20 test.constant
tellraw @s [{text:"あと",color:gray},{score:{name:"#cd_ready",objective:"test.job.work"}},"秒"]
return 0
