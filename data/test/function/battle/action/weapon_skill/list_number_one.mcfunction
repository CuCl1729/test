#> test:battle/action/weapon_skill/list_number_one
# @input
#   macro {form, label, nth}
#       その形が2つ以上あれば、名前の後ろに何番目かを付ける
# @within function test:battle/action/weapon_skill/list_number
$execute store result score #ws_n test.temporary run data get storage test: battle_ws.n.$(form)
$execute if score #ws_n test.temporary matches 2.. run data modify storage test: battle_ws.one.label set value "$(label)$(nth)"
