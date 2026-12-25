scoreboard players operation #bq_order test.buff.work *= #bq_ten test.buff.work
scoreboard players add #bq_order test.buff.work 4
scoreboard players add #bq_child_calls test.buff.work 1
execute if entity @s[tag=bq_review_b] run scoreboard players add #bq_child_target test.buff.work 1
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test{callback_marker:202} run scoreboard players add #bq_child_pointer test.buff.work 1
