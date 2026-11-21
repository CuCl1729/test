#> test:buff/tick_second
# リアルタイム戦闘での1秒ぶんの経過
# @context バフ保持者
# @within function test:buff/tick_second_all

scoreboard players set #buff_step test.buff.work 1
function test:buff/step
