#> test:buff/notify_apply
# @context 付与対象
# @input
#   macro {label, color}
# @within function test:buff/notify_one

$execute at @s if dimension test:arena run tellraw @a[distance=..64] ["",{selector:"@s"},{text:" は ",color:gray},{text:"$(label)",color:"$(color)"},{text:" 状態になった！",color:gray}]
$execute at @s unless dimension test:arena run tellraw @a[distance=..32] ["",{selector:"@s"},{text:" は ",color:gray},{text:"$(label)",color:"$(color)"},{text:" 状態になった！",color:gray}]
