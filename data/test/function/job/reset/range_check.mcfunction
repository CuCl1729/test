#> test:job/reset/range_check
# @context 確認待ちのプレイヤー
# @input
#   macro {station}
#       ステーションのUUID
# @within function test:job/reset/range

$execute if entity @e[tag=station,distance=..6,nbt={UUID:$(station)}] run return 0
function test:job/reset/clear
tellraw @s {text:"リセットを取り消した",color:"gray"}
