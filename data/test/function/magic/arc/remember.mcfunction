#> test:magic/arc/remember
# 当たった敵の番号を、跳ねる弾の当たった一覧(test: arc_work.hit)に足す
# @context 当たった敵
# @within function test:magic/arc/jump
function test:magic/homing/mark
data modify storage test: arc_work.hit append value 0
execute store result storage test: arc_work.hit[-1] int 1 run scoreboard players get #homing_eid test.temporary
