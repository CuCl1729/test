#> test:magic/field/member/apply_loop
# この場が掛けるバフを1件ずつ処理する
# @context 場に入った者
# @within
#   function test:magic/field/member/apply_loop
#   function test:magic/field/member/enter_check
#   function test:magic/field/member/stay_check
execute unless data storage test: field_work.apply_queue[0] run return 0

data modify storage test: field_work.pending_one set from storage test: field_work.apply_queue[0]
data remove storage test: field_work.apply_queue[0]
function test:magic/field/member/apply_one with storage test: field_work.pending_one

function test:magic/field/member/apply_loop
