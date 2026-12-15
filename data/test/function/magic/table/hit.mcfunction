#> test:magic/table/hit
# 左クリックした人(attack.player)が gather_work.uuid と同じなら、データを消す。工場の中か、その人(tag=magic_table_hitter)がクリエイティブなら樽を消す
# (次の test:station/tick で、樽の無い魔法台としてスポーンエッグが戻り、マーカーとこの interaction が消える)
# @context 魔法台の interaction(test:farm/attacked から。実行位置は左クリックした人)
# @within function test:farm/attacked

data modify storage test: gather_work.cmp set from storage test: gather_work.uuid
execute store success score #gather_diff test.temporary run data modify storage test: gather_work.cmp set from entity @s attack.player
execute if score #gather_diff test.temporary matches 1 run return 0
data remove entity @s attack
execute unless dimension test:factory unless entity @a[tag=magic_table_hitter,gamemode=creative] run return 0
execute at @s run playsound minecraft:block.wood.break block @a ~ ~ ~
execute at @s run setblock ~ ~ ~ air
