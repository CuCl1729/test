#> test:shield/step
# シールドの残り時間を #buff_step 秒進め、0 になったら消す(リアルタイムは1秒ごとに1、ターン制は自分の手番の終わりに10)
# @context シールドを持っている人
# @within
#   function test:battle/turn_end
#   function test:buff/tick_second_all
scoreboard players operation @s test.shield.time -= #buff_step test.buff.work
execute if score @s test.shield.time matches ..0 run function test:shield/clear
