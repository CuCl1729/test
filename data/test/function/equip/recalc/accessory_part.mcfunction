#> test:equip/recalc/accessory_part
# 自動発動の枠のキーの部位の部分を "acc<n>" にする
# @input
#   macro {n}
#       何個目のアクセサリーか(1から)
# @within function test:equip/recalc/accessory_loop

$data modify storage test: equip_work.part set value "acc$(n)"
