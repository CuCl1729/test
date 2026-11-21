#> test:item/gather_tool/give
# 作って足元に落とす(すぐ拾う。持ち物がいっぱいでも消えない)
# @context 受け取るプレイヤー
# @input
#   macro {id}
#       採取の道具のid
# @within function test:debug/give_gather_tools_loop

scoreboard players set #gather_built test.temporary 0
$execute store result score #gather_built test.temporary run function test:item/gather_tool/build {id:"$(id)"}
execute if score #gather_built test.temporary matches 1 at @s run function test:item/drop_at
