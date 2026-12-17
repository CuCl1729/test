#> test:job/skill/cd/start_at
# @context 使ったプレイヤー
# @input
#   macro {job, id}
#       職業とスキル
# @within function test:job/skill/cd/start
$execute if score @s test.battle.id matches 1.. run execute store result storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.cd_turn.$(job).$(id) int 1 run scoreboard players get #cd_len test.job.work
$execute unless score @s test.battle.id matches 1.. run execute store result storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.$(job).cd.$(id) int 1 run scoreboard players get #cd_len test.job.work
