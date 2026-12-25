#> test:battle/tick
# test.battle.awaiting_skill: 0=なし 1=スキルのタイプ選択待ち(チャット式) 2=同(トロッコ式)
#                             3=効果の組み合わせ選択待ち(チャット式) 4=同(トロッコ式)
#                             5=魔法/アクティブスキルの2択待ち(チャット式)
#                             6=アクティブスキル選択待ち(チャット式)
#                             7=使うアイテムの選択待ち(チャット式。アイテム式はトロッコで選ぶので状態を持たない)
# test.battle.awaiting_target: 0=なし 1=対象選択待ち(チャット式) 2=同(トロッコ式)
# トロッコ式の実際の検知はトロッコ本体が自分でtickするtest:battle/ui/cart/tick_skill_type /
# test:battle/ui/cart/tick_skill_effect / test:battle/ui/cart/tick_targetで行う(test:tick参照)。ここでのawaiting_skill/awaiting_targetは
# 他の処理(敵ターン等)を止めるための状態管理としてのみ使う
# @context 戦闘マーカー
# @within function test:tick

# 更新前の戦闘で入力待ちだった場合、回復や手番タイマーを進めず、新しい選択肢を作り直す。
execute if score @s test.battle.acting matches 1 if score @s test.battle.turn_timer matches 1.. unless data entity @s data.turn as @a[tag=battle_member,distance=..64] if function test:battle/ui/current_actor at @s run function test:battle/ui/reopen_turn
execute as @a[tag=battle_member,distance=..64] if function test:battle/ui/current_actor at @s run function test:battle/ui/hover/skill_tick

execute unless score @s test.battle.acting matches 1 run function test:battle/turn/start
execute if score @s test.battle.acting matches 1 if score @s test.battle.awaiting_skill matches 1 run function test:battle/ui/skill/poll
execute if score @s test.battle.acting matches 1 if score @s test.battle.awaiting_skill matches 3 run function test:battle/ui/skill_effect/poll
execute if score @s test.battle.acting matches 1 if score @s test.battle.awaiting_skill matches 6 run function test:battle/ui/active_skill/poll
execute if score @s test.battle.acting matches 1 if score @s test.battle.awaiting_skill matches 7 run function test:battle/ui/item/poll
execute if score @s test.battle.acting matches 1 if score @s test.battle.awaiting_target matches 1 run function test:battle/ui/target/poll
execute if score @s test.battle.acting matches 1 unless score @s test.battle.awaiting_skill matches 1.. unless score @s test.battle.awaiting_target matches 1.. if score @s test.battle.enemy_delay matches 1.. run function test:battle/turn/enemy_delay_tick
execute if score @s test.battle.acting matches 1 unless score @s test.battle.awaiting_skill matches 1.. unless score @s test.battle.awaiting_target matches 1.. unless score @s test.battle.enemy_delay matches 1.. run function test:battle/ui/chat/poll

# プレイヤーの手番の時間切れ(30秒で自動的に防御)と、手番の人がいなくなったときの手番飛ばし。
# 戦闘が終わってマーカーが消えた後に動かないよう、最後に置く
execute if score @s test.battle.acting matches 1 if score @s test.battle.turn_timer matches 1.. run function test:battle/turn/timer_tick
