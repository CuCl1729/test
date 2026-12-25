#> test:magic/field/member/renew_loop
# この場が掛けたバフを1件ずつ見て、切れていたら掛け直す
# @context 場の中に居続けている者
# @within
#   function test:magic/field/member/renew_loop
#   function test:magic/field/member/stay_check
execute unless data storage test: field_work.renew[0] run return 0

data modify storage test: field_work.renew_one set from storage test: field_work.renew[0]
data remove storage test: field_work.renew[0]
function test:magic/field/member/renew_one with storage test: field_work.renew_one

function test:magic/field/member/renew_loop
