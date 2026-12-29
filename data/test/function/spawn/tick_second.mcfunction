#> test:spawn/tick_second
# 毎秒、湧き場所ごと・マップごとに、出した敵がいなければ復活時間を数え、時間がたって近く(16)に誰もいなければ1体出す
# @within function test:tick
execute store result score #spawn_now test.temporary run time query gametime
execute as @e[tag=altar_enemy,tag=!battle_member,tag=!kill] at @s run function test:altar/watch
data modify storage test: spawn_work.q set value []
data modify storage test: spawn_work.q set from storage test: spawn_world.ids
function test:spawn/loop
