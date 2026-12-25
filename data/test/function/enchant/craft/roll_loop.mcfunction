#> test:enchant/craft/roll_loop
# #en_n 回、種類を1つずつ抽選して ench_work.list に足す
# @within
#   function test:enchant/craft/roll
#   function test:enchant/craft/roll_loop
execute if score #en_n test.temporary matches ..0 run return 0
function test:enchant/craft/roll_one with storage test: ench_work
scoreboard players remove #en_n test.temporary 1
function test:enchant/craft/roll_loop
