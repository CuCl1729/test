#> test:battle/enemy_ai/part/strike_buff_hit
# #damage で攻撃し、生きていれば enemy_ai_work.hit_buff を付ける(付与者はギミックが開いた buff/from)
# @context 攻撃を受けるプレイヤー
# @within
#   function test:battle/enemy_ai/part/target_all
#   function test:battle/enemy_ai/part/target_one

function test:battle/enemy_ai/part/magic_hit
execute unless score @s test.status.alive matches 1 run return 0
data modify storage test: buff_work.pending set from storage test: enemy_ai_work.hit_buff
function test:buff/apply_list
