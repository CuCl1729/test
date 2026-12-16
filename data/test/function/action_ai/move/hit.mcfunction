#> test:action_ai/move/hit
# 技を1人に当てる(#damage は test:action_ai/move/strike が作ったもの)。生きていれば技の命中時バフ
# @context 当たった人
# @within function test:action_ai/move/strike

function test:damage/
execute unless score @s test.status.alive matches 1 run return 0
execute unless data storage test: enemy_ai_work.hit_buff[0] run return 0
data modify storage test: buff_work.pending set from storage test: enemy_ai_work.hit_buff
function test:buff/apply_list
