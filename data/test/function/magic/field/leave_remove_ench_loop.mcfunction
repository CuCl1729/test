#> test:magic/field/leave_remove_ench_loop
# field_work.rm のバフを、鍵 ef<場の番号>(エンチャントの命中時の効果)のぶんだけ外す
# @context 場から出た相手
# @within
#   function test:magic/field/leave_remove
#   function test:magic/field/leave_remove_ench_loop
execute unless data storage test: field_work.rm[0] run return 0
data remove storage test: buff_work.src_arg
data modify storage test: buff_work.src_arg.id set from storage test: field_work.rm[0].id
data remove storage test: field_work.rm[0]
function test:magic/field/src_key_ench with storage test: field_work
function test:buff/remove_source with storage test: buff_work.src_arg
function test:magic/field/leave_remove_ench_loop
