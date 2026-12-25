#> test:battle/enemy_ai/interrupt/mark
# 使ったギミックを data.ai.used に記録する。もう使っていれば失敗
# @context 手番の敵
# @input
#   macro {id}
#       ギミックの id
# @within function test:battle/enemy_ai/interrupt/ready

$execute if data entity @s data.ai.used.$(id) run return fail
$data modify entity @s data.ai.used.$(id) set value 1b
return 1
