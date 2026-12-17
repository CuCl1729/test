#> test:job/conflict_entry
# @context プレイヤー
# @input
#   macro {id}
#       競合する職業
# @within function test:job/conflict_loop
$execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.unlocked.$(id) run scoreboard players set #job_conflict test.job.work 1
