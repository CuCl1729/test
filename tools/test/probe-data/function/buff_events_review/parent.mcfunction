scoreboard players operation #bq_order test.buff.work *= #bq_ten test.buff.work
scoreboard players add #bq_order test.buff.work 1
scoreboard players add #bq_parent_calls test.buff.work 1
scoreboard players operation #bq_parent_count test.buff.work = #buff_stacks test.buff.work
$scoreboard players set #bq_parent_macro test.buff.work $(count)
$scoreboard players set #bq_parent_power test.buff.work $(power)
data modify storage probe: bq_saved_event set from storage test: buff_event
data modify storage test: buff_work.pending set value [{id:"nested_input",stacks:7}]
data modify storage test: buff_context set value {owner:88}
data modify storage test: buff_runtime.arg set value {op:"grant",id:"bq_child",count:1,caster:-1}
execute as @e[tag=bq_review_b,limit=1] at @s run function test:buff/events/submit
execute if score #bq_child_calls test.buff.work matches 0 run scoreboard players add #bq_checks test.buff.work 1
execute if score #buff_stacks test.buff.work matches 2 run scoreboard players add #bq_checks test.buff.work 1
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test{callback_marker:101} run scoreboard players add #bq_checks test.buff.work 1
execute if data storage test: buff_work.pending[{id:"nested_input",stacks:7}] run scoreboard players add #bq_checks test.buff.work 1
execute if data storage test: buff_context{owner:88} run scoreboard players add #bq_checks test.buff.work 1
execute if data storage test: buff_runtime.result{ok:1b} if data storage test: buff_runtime.result.events[{id:"bq_child"}] run scoreboard players add #bq_checks test.buff.work 1
execute store success score #bq_event_changed test.buff.work run data modify storage probe: bq_saved_event set from storage test: buff_event
execute if score #bq_event_changed test.buff.work matches 0 run scoreboard players add #bq_checks test.buff.work 1
scoreboard players operation #bq_order test.buff.work *= #bq_ten test.buff.work
scoreboard players add #bq_order test.buff.work 2
