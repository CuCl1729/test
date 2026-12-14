#> test:ui/status/give_book
# @context ステータスの本を受け取りたいプレイヤー
# @within function test:debug/give_status_book

data remove storage test: loot.stat
execute store result storage test: loot.stat.level int 1 run scoreboard players get @s test.status.level
execute store result storage test: loot.stat.exp int 1 run scoreboard players get @s test.status.exp
execute store result storage test: loot.stat.skill_point int 1 run scoreboard players get @s test.status.skill_point
function test:big/text_score {obj:"test.status.hp",to:"loot.stat.hp"}
function test:big/text_score {obj:"test.status.hp_max",to:"loot.stat.hp_max"}
function test:big/text_score {obj:"test.status.mp",to:"loot.stat.mp"}
function test:big/text_score {obj:"test.status.mp_max",to:"loot.stat.mp_max"}
execute store result score #a test.big.hi run scoreboard players get @s test.status.atk.hi
execute store result score #a test.big.lo run scoreboard players get @s test.status.atk.lo
function test:big/text
data modify storage test: loot.stat.atk set from storage test: big.text
execute store result score #a test.big.hi run scoreboard players get @s test.status.def.hi
execute store result score #a test.big.lo run scoreboard players get @s test.status.def.lo
function test:big/text
data modify storage test: loot.stat.def set from storage test: big.text
execute store result storage test: loot.stat.crit_rate int 1 run scoreboard players get @s test.status.crit_rate
execute store result storage test: loot.stat.crit_damage int 1 run scoreboard players get @s test.status.crit_damage

function test:ui/status/build_book with storage test: loot.stat
