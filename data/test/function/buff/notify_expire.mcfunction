#> test:buff/notify_expire
# @context バフ保持者
# @input
#   macro {label, color}
# @within function test:buff/notify_one

$execute at @s if dimension test:arena run tellraw @a[distance=..64] ["",{selector:"@s"},{text:" の ",color:gray},{text:"$(label)",color:"$(color)"},{text:" が切れた",color:gray}]
$execute at @s unless dimension test:arena run tellraw @a[distance=..32] ["",{selector:"@s"},{text:" の ",color:gray},{text:"$(label)",color:"$(color)"},{text:" が切れた",color:gray}]
