#> test:item/weapon/lore/part_label
# @input
#   macro {icon, color, label}
#       行頭のアイコン(ステータスの色)と名前(灰色)
# @within function test:item/weapon/lore/stat_parts

$data modify storage test: lore_work.line append value {text:"$(icon) ",color:"$(color)"}
$data modify storage test: lore_work.line append value {text:"$(label) ",color:"gray"}
