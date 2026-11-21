#> test:magic/field/src_key
# 付与元のキーを "f<通し番号>" にする。場ごとに別の名前になるので、
# 同じidのバフを重ねている別の場のぶんと混ざらない
# @input
#   macro {fid}
#       この場の通し番号(ほかのキーも渡ってくるが使わない)
# @within
#   function test:magic/field/apply_one
#   function test:magic/field/leave_remove_loop
#   function test:magic/field/renew_one
$data modify storage test: buff_work.src_arg.key set value "f$(fid)"
