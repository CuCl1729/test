#> test:debug/research_show
# 自分の相の量と、調べ済みの観測を出す
# @context プレイヤー
# @within function test:debug/menu/page/research

function #oh_my_dat:please
tellraw @s {text:"― 相 ―",color:"gold"}
function test:aspect/ui/amounts
tellraw @s {nbt:"aspect_work.amounts[]",storage:"test:",interpret:true,separator:""}
tellraw @s {text:"― 調べ済み ―",color:"gold"}
data modify storage test: debug_work.give_queue set from storage test: asset.scan_ids
function test:debug/research_show_scans
