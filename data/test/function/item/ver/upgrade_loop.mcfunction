#> test:item/ver/upgrade_loop
# #iv_k test.temporary の次の版から今の版まで、移し替えの手順を1つずつ当てる
# @within
#   function test:item/ver/upgrade
#   function test:item/ver/upgrade_loop

execute if score #iv_k test.temporary >= #item_ver test.constant run return 0
scoreboard players add #iv_k test.temporary 1
execute store result storage test: item_ver.k int 1 run scoreboard players get #iv_k test.temporary
function test:item/ver/migrate with storage test: item_ver
function test:item/ver/upgrade_loop
