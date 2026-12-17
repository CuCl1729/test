#> test:battle/ui/target_minecart_populate
# 生存している対象候補を全スロットへ反映し直す
# (最大8体まで。各スロットが表す対象のturn_orderをストレージへ控えておき、
#  取られた時にどの対象かを引けるようにする)
# @context 対象選択中のプレイヤー(トロッコ式)
# @within
#   function test:battle/ui/target_minecart
#   function test:battle/ui/target_minecart_toggle

data remove entity @n[tag=target_minecart] Items
data remove entity @n[tag=battle_marker,distance=..64] data.turn.target_slot

scoreboard players set #target_slot test.temporary 0
execute unless data entity @n[tag=battle_marker,distance=..64] data.turn{pick_ally:1b} as @e[tag=battle_member,tag=enemy,distance=..64,scores={test.status.alive=1}] run function test:battle/ui/target_minecart_populate_slot
execute if data entity @n[tag=battle_marker,distance=..64] data.turn{pick_ally:1b} as @a[tag=battle_member,distance=..64,scores={test.status.alive=1}] run function test:battle/ui/target_minecart_populate_slot

data modify entity @n[tag=target_minecart] Items append value {Slot:8b,id:"ender_eye",count:1,components:{"minecraft:custom_name":{text:"決定する",italic:false},"minecraft:custom_data":{test:{target_pick:"confirm"}}}}

execute as @n[tag=target_minecart,distance=..4] at @s run function test:battle/ui/cart_bind {screen:"target"}
