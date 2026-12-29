#> test:altar/give_back
# 円に残すと次もまた呼んでしまうので、投げた人の足元へ移す(戦闘で test:arena にいても)
# @context クリエイティブの人(altar_free)が投げた、円の中のアイテム
# @within function test:altar/take
scoreboard players reset @s
tag @s remove altar_item
data modify entity @s PickupDelay set value 0s
teleport @s @a[tag=altar_free,limit=1]
tag @a[tag=altar_free] remove altar_free
