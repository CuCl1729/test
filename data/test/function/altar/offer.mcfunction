#> test:altar/offer
# 円の中に落ちている捧げ物を数え、足りていれば呼ぶ。足りなければ、近くの人に数と今のレベルを見せる(追加の捧げ物は、まだ拾い直せる)
# 実行位置 = 祭壇の中心
# @input
#   macro {r}
# @within function test:altar/check
$execute as @e[type=item,distance=..$(r)] if data entity @s {OnGround:1b} run tag @s add altar_item
execute store result score #altar_need test.temporary run data get storage test: altar_work.def.main.n
scoreboard players operation #altar_want test.temporary = #altar_need test.temporary
function test:altar/pick with storage test: altar_work.def.main
scoreboard players operation #altar_main test.temporary = #altar_got test.temporary
scoreboard players set #altar_lv test.temporary 1
data modify storage test: altar_work.q set from storage test: altar_work.def.extra
function test:altar/extra
execute if score #altar_main test.temporary < #altar_need test.temporary as @a[distance=..6,tag=!battle_member] run function test:altar/hint with storage test: altar_work.def.main
execute if score #altar_main test.temporary >= #altar_need test.temporary run function test:altar/call
scoreboard players reset @e[tag=altar_item] test.temporary
tag @e[tag=altar_item] remove altar_item
