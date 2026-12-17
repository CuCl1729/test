#> test:battle/ui/target_display
# 対象選択中の表示をやり直す(トグルの度に呼ばれる)。@sには依存しない(@aへ直接表示するため)
# @within
#   function test:battle/ui/target_resolve
#   function test:battle/ui/target_select

execute unless data entity @n[tag=battle_marker,distance=..64] data.turn{pick_ally:1b} run tellraw @a[distance=..64] [{text:"攻撃対象を選んでください",color:light_purple}]
execute if data entity @n[tag=battle_marker,distance=..64] data.turn{pick_ally:1b} run tellraw @a[distance=..64] [{text:"対象を選んでください",color:light_purple}]

execute unless data entity @n[tag=battle_marker,distance=..64] data.turn{pick_ally:1b} as @e[tag=battle_member,tag=enemy,distance=..64,scores={test.status.alive=1}] run function test:battle/ui/target_display_target
# 味方を選ぶとき(職業スキル party_buff の1人)は同じ戦闘の生きているプレイヤー
execute if data entity @n[tag=battle_marker,distance=..64] data.turn{pick_ally:1b} as @a[tag=battle_member,distance=..64,scores={test.status.alive=1}] run function test:battle/ui/target_display_target

tellraw @a[distance=..64] [{text:"[決定]",color:aqua,click_event:{action:"run_command",command:"/trigger test.battle.target_select set 999"}}]
