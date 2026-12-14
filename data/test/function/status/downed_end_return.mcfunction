#> test:status/downed_end_return
# 全滅したか [あきらめる] を押した人を、HP 満タンで同じディメンションの一番近いセーフエリア(tag=safe_area)へ送る
# @context 倒れた人
# @within
#   function test:consumable/heal
#   function test:status/downed_tick
scoreboard players operation @s test.status.hp.hi = @s test.status.hp_max.hi
scoreboard players operation @s test.status.hp.lo = @s test.status.hp_max.lo
function test:status/hp/sync
function test:status/downed_end_revived
execute unless entity @e[tag=safe_area,distance=0..] run return run tellraw @s {text:"帰還先が見つからないため、その場で復帰しました",color:"gray"}
tp @s @e[tag=safe_area,distance=0..,sort=nearest,limit=1]
