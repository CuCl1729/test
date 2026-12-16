#> test:battle/enemy_ai/interrupt
# 行動パターンに無いギミック(interrupt:1b)のうち、HP条件を満たして未使用の最初の1つを出す。出したら 1
# @context 手番の敵
# @within function test:battle/enemy_ai/pattern

data modify storage test: enemy_ai_work.gimmick_queue set value []
data modify storage test: enemy_ai_work.gimmick_queue append from entity @s data.ai.gimmicks[{interrupt:1b}]
return run function test:battle/enemy_ai/interrupt_loop
