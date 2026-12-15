#> test:quest/notify_show
# @context プレイヤー
# @input
#   macro {name, desc, c, n, tgt}
#       表示する中身と、出す相手(@s か、メインなら @a)
# @within function test:quest/notify_load

$execute as $(tgt) store success score @s test.ui.bar_shown run execute store success score @s test.ui.bar_shown run title @s actionbar [{text:"\uE083 ",color:"yellow"},{text:"$(name): ",color:"gold"},{text:"$(desc) ",color:"white"},{text:"$(c)/$(n)",color:"aqua"}]
$execute as $(tgt) at @s run playsound minecraft:entity.experience_orb.pickup master @s
