#> test:battle/action/flee
# 戦闘から逃げる。手番に床の端まで歩いたときに呼ばれる(生きているボスがいる戦闘では逃げられない)。
# - ほかに生きているプレイヤーがいなければ、戦闘そのものを終える(test:battle/close/end。敵もフィールドへ戻る。勝敗は付かない)
# - いれば自分だけフィールドへ戻り(test:battle/close/return_member)、戦闘マーカーが手番を進める(test:battle/turn_end)
# @context 手番のプレイヤー
# @within
#   function test:battle/edge/reach
#   function test:battle/ui/item/select

# 生きているボスがいる戦闘からは逃げられない(手番は使わず、行動を選び直す)
scoreboard players operation #flee_battle test.battle.id = @s test.battle.id
scoreboard players set #flee_boss test.temporary 0
execute as @e[tag=boss,tag=battle_member,distance=..64,scores={test.status.alive=1}] if score @s test.battle.id = #flee_battle test.battle.id run scoreboard players set #flee_boss test.temporary 1
execute if score #flee_boss test.temporary matches 1 run return run function test:battle/action/flee/refused

function test:battle/ui/cleanup
tellraw @a[distance=..64] ["",{selector:"@s"},{text:" は逃げ出した",color:gray}]

scoreboard players operation #flee_battle test.battle.id = @s test.battle.id
tag @s add battle_fleeing
scoreboard players set #flee_others test.temporary 0
execute as @a[tag=battle_member,tag=!battle_fleeing,distance=..64,scores={test.status.alive=1}] if score @s test.battle.id = #flee_battle test.battle.id run scoreboard players add #flee_others test.temporary 1
tag @s remove battle_fleeing

# 戦闘が終わると敵も元の場所へ戻る。その場所はまだアリーナにいるうちに覚えておく
data remove storage test: flee_work.e
scoreboard players operation #fl_px test.temporary = @s test.battle.return_x
scoreboard players operation #fl_pz test.temporary = @s test.battle.return_z
scoreboard players set #fl_best test.temporary 2147483647
execute if score #flee_others test.temporary matches 0 as @e[tag=enemy,tag=battle_member,distance=..64] if score @s test.battle.id = #flee_battle test.battle.id run function test:battle/action/flee/mark
execute if score #flee_others test.temporary matches 0 as @e[tag=battle_marker,distance=..64] if score @s test.battle.id = #flee_battle test.battle.id at @s run function test:battle/close/end
# 戻った所で敵と重なると、すぐまた戦闘が始まる
execute if score #flee_others test.temporary matches 0 unless entity @s[tag=battle_member] at @s run return run function test:battle/action/flee/away

# 手番を進めてから戻る(手番の終わりの処理は、まだアリーナにいる間に済ませる。UIは上の cleanup で片付け済み)
execute as @e[tag=battle_marker,distance=..64] if score @s test.battle.id = #flee_battle test.battle.id at @s run function test:battle/turn_end
function test:battle/close/return_member
function test:battle/action/flee/grace
