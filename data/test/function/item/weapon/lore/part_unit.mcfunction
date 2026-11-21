#> test:item/weapon/lore/part_unit
# @input
#   macro {unit}
#       値の単位("%" か、実数のステータスなら空文字)
# @within function test:item/weapon/lore/stat_parts

$data modify storage test: lore_work.line append value {text:"$(unit)",color:"aqua"}
