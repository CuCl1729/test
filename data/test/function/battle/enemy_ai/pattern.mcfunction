#> test:battle/enemy_ai/pattern
# 行動パターン(data.ai.pattern)の次の手を出す。最後まで行ったら最初に戻る。手の番号は test.ai.step に持つ
# @context 手番の敵
# @within function test:battle/enemy_ai/decide

# パターンに無いギミックは割り込み: HP条件を満たした最初の行動を1回だけ置き換え、手は進めない
execute if data entity @s data.ai.gimmicks[{interrupt:1b}] if function test:battle/enemy_ai/interrupt run return 1

execute unless score @s test.ai.step matches 0.. run scoreboard players set @s test.ai.step 0
execute store result score #pat_n test.buff.work if data entity @s data.ai.pattern[]
scoreboard players operation @s test.ai.step %= #pat_n test.buff.work
execute store result storage test: enemy_ai_work.pat.i int 1 run scoreboard players get @s test.ai.step
scoreboard players add @s test.ai.step 1
function test:battle/enemy_ai/pattern_step with storage test: enemy_ai_work.pat
