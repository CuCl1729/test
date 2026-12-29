#> test:altar/pick
# 円の中の素材 id を #altar_want 個まで使うことにし(使う数は、そのアイテムの test.temporary)、使える数を #altar_got に入れる
# @input
#   macro {id}
#       素材のid
# @within
#   function test:altar/extra
#   function test:altar/offer
scoreboard players set #altar_got test.temporary 0
$execute as @e[tag=altar_item] if items entity @s contents *[custom_data~{test:{material:{kind:"$(id)"}}}] run function test:altar/pick_one
