#> test:player/assign_pid
# プレイヤーの番号 test.pid(1から)を配る(店・銀行のトロッコの持ち主と、UIアイテムの印に使う)
# @context まだ番号の無いプレイヤー
# @within function test:tick

scoreboard players add #pid_next test.pid 1
scoreboard players operation @s test.pid = #pid_next test.pid
