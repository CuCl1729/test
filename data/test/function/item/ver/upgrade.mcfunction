#> test:item/ver/upgrade
# storage test: loot.item に、その版より後の移し替えの手順(test:item/ver/migrate/v<番号>)を順に当てて、今の版にする。
# 版の無いアイテムは 0 とみなす。今の版のアイテムには何もしない
# @within
#   function test:item/refresh/k/gear
#   function test:item/refresh/k/magic

execute store result score #iv_k test.temporary run data get storage test: loot.item.components."minecraft:custom_data".test.ver
function test:item/ver/upgrade_loop
function test:item/ver/stamp
