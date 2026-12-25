#> test:battle/ui/target/minecart_toggle
# $(index) = 取られたスロット番号(0〜7)
# @context 対象アイコンを取ったプレイヤー(トロッコ式)
# @input
#   macro {index}
# @within function test:battle/ui/cart/answer

$execute store result score #picked_turn_order test.temporary run data get entity @n[tag=battle_marker,distance=..64] data.turn.target_slot[$(index)]

# test:battle/ui/target/toggleは敵を@sにして呼ぶので、手番の人(@s)の選択できる数をここで控えておく
scoreboard players operation #target_max test.battle.target_max = @s test.battle.target_max
execute unless data entity @n[tag=battle_marker,distance=..64] data.turn{pick_ally:1b} as @e[tag=battle_member,tag=enemy,distance=..64] if score @s test.battle.turn_order = #picked_turn_order test.temporary run function test:battle/ui/target/toggle
execute if data entity @n[tag=battle_marker,distance=..64] data.turn{pick_ally:1b} as @a[tag=battle_member,distance=..64] if score @s test.battle.turn_order = #picked_turn_order test.temporary run function test:battle/ui/target/toggle

execute store result storage test: battle.temporary.clear_turn_order int 1 run scoreboard players get #picked_turn_order test.temporary
function test:battle/ui/target/minecart_toggle_clear with storage test: battle.temporary

function test:battle/ui/target/minecart_populate
