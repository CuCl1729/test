#> test:battle/close/return_member
# @context 戦闘から戻る参加者(勝敗が付いたときの生存者と、逃げた人)
# @within
#   function test:battle/action/flee
#   function test:battle/close/end
#   function test:battle/rejoin

# 戦闘中のバフ・デバフは持ち越さない(フィールドでは時間が進まないため、止まったまま次の戦闘に残ってしまう)。
# 防具の自動発動の残った予約も、フィールドで実行しないよう消す
function test:buff/clear {reason:"battle_end"}
execute if entity @s[type=player] run function test:equip/proc/clear_queue
execute if entity @s[type=player] run function test:job/skill/cd/battle_end

execute store result storage test: battle.temporary.x int 1 run scoreboard players get @s test.battle.return_x
execute store result storage test: battle.temporary.y int 1 run scoreboard players get @s test.battle.return_y
execute store result storage test: battle.temporary.z int 1 run scoreboard players get @s test.battle.return_z

scoreboard players set @s test.battle.id 0
# 手番の順番も消す(残っていると、右クリックで戦闘の行動判定が動いてしまう)
scoreboard players set @s test.battle.turn_order 0
tag @s remove battle_member

execute in test:turn run function test:battle/close/return_member_tp with storage test: battle.temporary