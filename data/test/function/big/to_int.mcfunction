#> test:big/to_int
# #a を32bitの整数にして返す。収まらなければ 2147483647 か -2147483648 で止める
# @within
#   function test:buff/resource/mitigate_unit
#   function test:damage/apply_type
#   function test:enchant/extra_one
execute store success score #big_ok test.temporary store result score #big_x test.temporary run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:score","target":{"type":"minecraft:fixed","name":"#a"},"score":"test.big.hi"},10000]},{"type":"minecraft:score","target":{"type":"minecraft:fixed","name":"#a"},"score":"test.big.lo"}]}
execute if score #big_ok test.temporary matches 1 run return run scoreboard players get #big_x test.temporary
execute if score #a test.big.hi matches 0.. run return 2147483647
return -2147483648
