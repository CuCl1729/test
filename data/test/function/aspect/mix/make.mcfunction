#> test:aspect/mix/make
# 相 a と b を n ずつ使って id を n 作り、見つけた印を付ける。足りなければ何もしない。クリエイティブの人は減らない
# @context プレイヤー(please 実行済み)
# @input
#   macro {id, a, b, n}
#       できる相、混ぜる相、数
# @within
#   function test:aspect/mix/try
#   function test:aspect/ui/bulk/do

$execute if entity @s[gamemode=!creative] unless score @s test.aspect.$(a) matches $(n).. run return run data modify storage test: ui_work.notice set value {text:"相が足りない",color:"red"}
$execute if entity @s[gamemode=!creative] unless score @s test.aspect.$(b) matches $(n).. run return run data modify storage test: ui_work.notice set value {text:"相が足りない",color:"red"}
$execute if entity @s[gamemode=!creative] run scoreboard players remove @s test.aspect.$(a) $(n)
$execute if entity @s[gamemode=!creative] run scoreboard players remove @s test.aspect.$(b) $(n)
$scoreboard players add @s test.aspect.$(id) $(n)
$data modify storage test: ui_work.notice set value {text:"",color:"aqua",extra:[{text:""},{text:"+$(n)"}]}
$execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.aspect.known.$(id) run data modify storage test: ui_work.notice.extra[1] set value {text:" を見つけた！",color:"gold"}
$data modify storage test: ui_work.notice.extra[0].text set from storage test: asset.aspects[{id:"$(id)"}].label
$data modify storage test: ui_work.notice.extra[0].color set from storage test: asset.aspects[{id:"$(id)"}].color
$data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.aspect.known.$(id) set value 1b
playsound minecraft:block.brewing_stand.brew master @s ~ ~ ~ 1 1.4
