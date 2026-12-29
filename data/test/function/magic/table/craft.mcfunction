#> test:magic/table/craft
# 並べた要素で魔法を作って渡し(足元に落として拾わせる)、並べた要素を空にして画面を開き直す。作れなければ何も使わない
# @context プレイヤー
# @within function test:magic/table/open

execute unless function test:magic/table/near run return fail
function #oh_my_dat:please
function test:magic/table/load
execute if score #mt_ok test.temporary matches 0 run playsound minecraft:block.barrel.close master @s ~ ~ ~ 1 0.6
execute if score #mt_ok test.temporary matches 0 run data modify storage test: ui_work.notice set value {text:"作れません",color:"red"}
execute if score #mt_ok test.temporary matches 0 run return run function test:magic/table/open
function test:magic/table/cost
execute if score #asp_ok test.temporary matches 0 run playsound minecraft:block.barrel.close master @s ~ ~ ~ 1 0.6
execute if score #asp_ok test.temporary matches 0 run data modify storage test: ui_work.notice set value {text:"相が足りない: ",color:"red",extra:[{text:""}]}
execute if score #asp_ok test.temporary matches 0 run data modify storage test: ui_work.notice.extra[0].text set from storage test: aspect_work.missing
execute if score #asp_ok test.temporary matches 0 run return run function test:magic/table/open
function test:aspect/need/pay

# つないだ魔法には通し番号を付ける(「再使用で」が、自分の置いた物のうちどの魔法のものかを見分けるため)
execute if data storage test: magic.loot.status.chain[0] run scoreboard players add #magic_uid test.time 1
execute if data storage test: magic.loot.status.chain[0] store result storage test: magic.loot.status.uid int 1 run scoreboard players get #magic_uid test.time
data modify storage test: loot.context set value "give"
function test:item/magic/give
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 1 1.4
particle minecraft:totem_of_undying ~ ~1 ~ 0.4 0.5 0.4 0.3 20 force @s

data modify storage test: ui_work.notice set value {text:"作った: ",color:"green",extra:[]}
data modify storage test: ui_work.notice.extra set from storage test: magic.loot.name
function #oh_my_dat:please
data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.magic_table.build set value []
return run function test:magic/table/open
