#> test:status/downed_start
# test:action で HP が 0 になった人を、蘇生を待つ状態にする(時間切れはない。test:status/downed_tick)。
# 動けず攻撃できないが、周りは見える。チャットの [あきらめる] でセーフエリアへ戻れる
# @context 倒れた人
# @within
#   function test:consumable/heal
#   function test:damage/kill
tag @s add downed
scoreboard players set @s test.status.downed_timer 0
function test:buff/clear {reason:"death"}
effect give @s minecraft:slowness infinite 255 true
effect give @s minecraft:weakness infinite 255 true
scoreboard players set @s test.give_up 0
scoreboard players enable @s test.give_up
tellraw @s [{text:"倒れた ",color:"red"},{text:"[あきらめる]",color:"gray",click_event:{action:"run_command",command:"/trigger test.give_up set 1"}}]
