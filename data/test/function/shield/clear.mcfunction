#> test:shield/clear
# シールドを消す
# @context 対象
# @within
#   function test:buff/clear
#   function test:shield/absorb
#   function test:shield/add
#   function test:shield/step
scoreboard players set @s test.status.shield.hi 0
scoreboard players set @s test.status.shield.lo 0
scoreboard players set @s test.shield.time 0
