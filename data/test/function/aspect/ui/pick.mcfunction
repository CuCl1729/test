#> test:aspect/ui/pick
# 混ぜる相を選ぶ。1つ目は控えておき、2つ目で混ぜる。同じ相をもう一度押すと選び直し
# @context プレイヤー
# @input
#   macro {id}
#       相
# @within function test:aspect/ui/open/btn

execute unless function test:magic/table/near run return fail
function #oh_my_dat:please
data modify storage test: aspect_work.m set value {a:""}
data modify storage test: aspect_work.m.a set from storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.aspect.pick
data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.aspect.pick
$execute if data storage test: aspect_work.m{a:""} run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.aspect.pick set value "$(id)"
$data modify storage test: aspect_work.m merge value {b:"$(id)",n:1}
$execute unless data storage test: aspect_work.m{a:""} unless data storage test: aspect_work.m{a:"$(id)"} run function test:aspect/mix/try with storage test: aspect_work.m
return run function test:aspect/ui/open
