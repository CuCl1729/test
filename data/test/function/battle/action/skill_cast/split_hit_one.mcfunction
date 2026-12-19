#> test:battle/action/skill_cast/split_hit_one
# 追加の当たり1回(本来の当たりと同じダメージと、当てるバフ)
# @context 当たる敵
# @within
#   function test:battle/action/skill_cast/arc_hit_loop
#   function test:battle/action/skill_cast/split_hit_loop
function test:battle/action/skill_cast/magic_hit
execute if data storage test: magic_buff.debuff[0] run data modify storage test: buff_work.pending set from storage test: magic_buff.debuff
execute if data storage test: magic_buff.debuff[0] if entity @s[scores={test.status.alive=1}] run function test:buff/apply_list
