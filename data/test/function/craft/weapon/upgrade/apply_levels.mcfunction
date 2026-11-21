#> test:craft/weapon/upgrade/apply_levels
# #upgrade_count(test.temporary)の回数だけ item/weapon/level_up/ を実行する再帰関数
# @context 強化炉マーカー
# @within
#   function test:craft/weapon/upgrade/apply_levels
#   function test:craft/weapon/upgrade/craft

execute if score #upgrade_count test.temporary matches 1.. run function test:item/weapon/level_up/
execute if score #upgrade_count test.temporary matches 1.. run scoreboard players remove #upgrade_count test.temporary 1
execute if score #upgrade_count test.temporary matches 1.. run function test:craft/weapon/upgrade/apply_levels
