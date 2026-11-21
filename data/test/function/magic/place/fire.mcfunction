#> test:magic/place/fire
# 実行位置 = 設置物。その位置で次の段を始め(test:magic/chain/next)、設置物は消える
# @context 起動した設置物
# @within
#   function test:magic/place/recast
#   function test:magic/place/tick
#   function test:magic/place/touch
execute at @s run function test:magic/chain/next
function test:magic/root/kill
