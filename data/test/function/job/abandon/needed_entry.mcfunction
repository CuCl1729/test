#> test:job/abandon/needed_entry
# @context プレイヤー
# @input
#   macro {id, label}
#       手放す職業を前提に持つ職業
# @within function test:job/abandon/needed_loop
$execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.unlocked.$(id) run data modify storage test: job_work.abandon_by set value "$(label)"
