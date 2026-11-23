#> test:magic/field/src_key_ench
# エンチャントの命中時の効果の鍵 ef<場の番号>(test:enchant/src_key と同じ形)
# @input
#   macro {fid}
# @within function test:magic/field/leave_remove_ench_loop
$data modify storage test: buff_work.src_arg.key set value "ef$(fid)"
