#> test:job/recalc_bonus/trait_loop
# job_work.passive_queue(その職業のユニークスキル)を末尾から取り出し、取得済みのものの効果を立てる
# @context プレイヤー(oh_my_dat はその人を指している)
# @input
#   macro {job}
#       職業
# @within
#   function test:job/recalc_bonus/entry
#   function test:job/recalc_bonus/trait_loop
execute unless data storage test: job_work.passive_queue[-1] run return 0
data modify storage test: job_work.passive_entry set from storage test: job_work.passive_queue[-1]
data remove storage test: job_work.passive_queue[-1]
$data modify storage test: job_work.passive_entry.job set value "$(job)"
function test:job/recalc_bonus/trait with storage test: job_work.passive_entry
$function test:job/recalc_bonus/trait_loop {job:"$(job)"}
