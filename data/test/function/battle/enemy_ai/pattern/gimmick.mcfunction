#> test:battle/enemy_ai/pattern/gimmick
# 行動パターンの手と同じ id のギミックを出す(重み・HP条件・クールダウンは見ない)
# @context 手番の敵
# @input
#   macro {step}
#       ギミックの id
# @within function test:battle/enemy_ai/pattern/step

# 見つからない手(シートを変える前に出た敵)は普通に攻撃する。手番を必ず終えるため
$execute unless data entity @s data.ai.gimmicks[{id:"$(step)"}] run return run function test:battle/action/attack
$data modify storage test: enemy_ai_work.dispatch_entry set from entity @s data.ai.gimmicks[{id:"$(step)"}]
function test:battle/enemy_ai/roll/act_gimmick with storage test: enemy_ai_work.dispatch_entry
