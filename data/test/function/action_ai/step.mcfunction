#> test:action_ai/step
# 向いている方へ dist だけ進む。高さは地面に合わせ、1段までなら上り下りする(test:action_ai/step_to)。
# ヴェックスは1ブロック浮いているので、1つ下を足の高さとして見る
# @context 敵(実行位置・向きは敵)
# @input
#   macro {dist}
# @within
#   function test:action_ai/decide
#   function test:action_ai/wander
$execute if entity @s[type=minecraft:vex] positioned ^ ^ ^$(dist) positioned ~ ~-1 ~ run return run function test:action_ai/step_to {lift:1}
$execute positioned ^ ^ ^$(dist) run function test:action_ai/step_to {lift:0}
