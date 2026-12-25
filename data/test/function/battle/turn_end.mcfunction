#> test:battle/turn_end
# @context 行動を終えたエンティティ
# @within
#   function test:battle/**
#   function test:job/**

execute if score #log_battle test.debug.enabled matches 1 run function test:debug/trace/battle/turn_end

# 1手番に何回も動く敵(シートの「行動回数」)は、まだ動けるうちは手番を終えずにもう一度動く。
# バフの経過・防具の自動発動・報酬・勝敗の判定は、最後の行動のあとに1回だけ
execute if score @s test.ai.actions matches 1.. if entity @s[tag=enemy] if function test:battle/turn/enemy_again run return 0

# ターン制ではバフ/デバフの継続時間を時間経過で減らさず、保持者の手番が終わるたびに10秒ぶん進める
# (バフは常に「秒」で持っているので、これだけで「継続時間(秒)/10 ターン」になる)。
# HPが0の実行者でturn_endが呼ばれる経路(test:battle/turn/start_actor)があるため、そこでは進めない
execute if entity @s[tag=buffed] unless score @s test.status.alive matches 0 run scoreboard players set #buff_step test.buff.work 10
execute if entity @s[tag=buffed] unless score @s test.status.alive matches 0 run function test:buff/step
# シールドの残り時間もバフと同じく、自分の手番の終わりに10秒ぶん進める
execute if score @s test.shield.time matches 1.. unless score @s test.status.alive matches 0 run scoreboard players set #buff_step test.buff.work 10
execute if score @s test.shield.time matches 1.. unless score @s test.status.alive matches 0 run function test:shield/step

# 行動の直後に、防具の自動発動と倒した敵の報酬(勝敗を決める check_end より前)
execute at @s run function test:battle/turn/proc_all

data remove entity @n[tag=battle_marker,distance=..64] data.turn
scoreboard players add @e[tag=battle_marker,sort=nearest,limit=1] test.battle.current_turn 1
execute if score @e[tag=battle_marker,sort=nearest,limit=1] test.battle.current_turn > @e[tag=battle_marker,sort=nearest,limit=1] test.battle.member_count run scoreboard players set @e[tag=battle_marker,sort=nearest,limit=1] test.battle.current_turn 1

# 手番の制限時間を止める(敵の手番でも acting は1なので、残っていると数え続けてしまう)
scoreboard players set @e[tag=battle_marker,sort=nearest,limit=1] test.battle.turn_timer 0
scoreboard players set @e[tag=battle_marker,sort=nearest,limit=1] test.battle.acting 0
execute at @s run function test:battle/close/check_end