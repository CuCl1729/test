#> test:battle/turn/open_player_turn
# アリーナごとに、この手番だけの装備と選択肢を保持する。
# @context 手番のプレイヤー
# @within
#   function test:battle/turn/start_player
#   function test:battle/ui/reopen_turn

data modify entity @n[tag=battle_marker,distance=..64] data.turn set value {}
function #oh_my_dat:please

# 入力を待つ間も、武器と命中時のバフはこのアリーナの手番に属する。
data modify entity @n[tag=battle_marker,distance=..64] data.turn.actor_weapon set value {}
data modify entity @n[tag=battle_marker,distance=..64] data.turn.actor_weapon.buff_on_hit set from storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].player_data.SelectedItem.components."minecraft:custom_data".test.buff_on_hit
# 通常攻撃・剣のスキルのダメージ計算用に、武器の custom_data も丸ごと控える(test:battle/action/attack/resolve)
data modify entity @n[tag=battle_marker,distance=..64] data.turn.actor_weapon.item set from storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].player_data.SelectedItem.components."minecraft:custom_data"

execute if score @s test.settings.battle_ui matches 1 run function test:battle/ui/chat
execute if score @s test.settings.battle_ui matches 2 run function test:battle/ui/item