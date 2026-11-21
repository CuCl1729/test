#> test:buff/notify_apply_stacked
# 重ねがけできるバフ用。現在のスタック数と上限を出して、頭打ちになったことが分かるようにする
# @context 付与対象
# @input
#   macro {stacks}
#   macro {label, color, max_stacks}
# @within function test:buff/notify_one

$execute at @s if dimension test:arena run tellraw @a[distance=..64] ["",{selector:"@s"},{text:" は ",color:gray},{text:"$(label)",color:"$(color)"},{text:" x$(stacks)/$(max_stacks)",color:"$(color)"},{text:" 状態になった！",color:gray}]
$execute at @s unless dimension test:arena run tellraw @a[distance=..32] ["",{selector:"@s"},{text:" は ",color:gray},{text:"$(label)",color:"$(color)"},{text:" x$(stacks)/$(max_stacks)",color:"$(color)"},{text:" 状態になった！",color:gray}]
