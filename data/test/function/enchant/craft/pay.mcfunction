#> test:enchant/craft/pay
# at 樽。
# @input
#   macro {asset, config, test}
#       enchant/craft/cost_check で足りると確かめた後)
#   macro {enchant_xp_levels}
# @within function test:enchant/craft
$xp add @a[tag=station_user,limit=1] -$(enchant_xp_levels) levels
scoreboard players operation #en_have test.temporary -= #en_need test.temporary
execute if score #en_have test.temporary matches ..0 run data remove block ~ ~ ~ Items[{Slot:10b}]
execute if score #en_have test.temporary matches 1.. store result block ~ ~ ~ Items[{Slot:10b}].count int 1 run scoreboard players get #en_have test.temporary
