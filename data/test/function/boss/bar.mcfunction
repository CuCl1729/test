#> test:boss/bar
# ボスのボスバー(紫、名前とHPの割合)を出し続ける。番号が無ければ配り、バーが無ければ作る
# @context ボス(at @s)
# @within function test:tick

execute unless score @s test.boss.bar matches 1.. run scoreboard players add #boss_next test.boss.bar 1
execute unless score @s test.boss.bar matches 1.. run scoreboard players operation @s test.boss.bar = #boss_next test.boss.bar
execute store result storage test: boss_work.n int 1 run scoreboard players get @s test.boss.bar
function test:boss/bar_set with storage test: boss_work
