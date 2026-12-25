#> test:job/recalc_bonus/trait_effect_loop
# 内部。複合ユニークスキルの job_work.effect_queue を先頭から1件ずつ実行する
# @context プレイヤー(oh_my_dat はその人を指している)
# @within
#   function test:job/recalc_bonus/trait
#   function test:job/recalc_bonus/trait_effect_loop
execute unless data storage test: job_work.effect_queue[0] run return 0
data modify storage test: job_work.effect_entry set from storage test: job_work.effect_queue[0]
data remove storage test: job_work.effect_queue[0]
function test:job/recalc_bonus/trait_effect with storage test: job_work.effect_entry
return run function test:job/recalc_bonus/trait_effect_loop
