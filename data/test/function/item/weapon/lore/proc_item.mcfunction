#> test:item/weapon/lore/proc_item
# 「<消耗品の名前>(<every>回ごと)」を作りかけの行に足す
# (everyは今の定義から読む。定義が無いときや、instantのイベント(毎回使う)では回数を出さない)
# @input
#   macro {item, event}
#       アイテムの枠に設定した消耗品のidと、枠のイベント
# @within function test:item/weapon/lore/proc_line

function test:item/weapon/lore/proc_name {color:"green"}

$execute unless data storage test: asset.consumable.$(item) run return 0
$execute if data storage test: asset.equip.proc_events[{id:"$(event)",instant:1b}] run return 0
data modify storage test: lore_work.line append value {text:"(",color:"dark_gray"}
$data modify storage test: lore_work.n set from storage test: asset.consumable.$(item).every
function test:item/weapon/lore/num
data modify storage test: lore_work.line append value {text:"回ごと)",color:"dark_gray"}
