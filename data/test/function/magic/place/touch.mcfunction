#> test:magic/place/touch
# 持ち主以外のプレイヤー(tag=!device_owner)か、戦闘に入っていない敵が radius 以内に来たら起動する
# @context 設置物(at @s)
# @input
#   macro {radius}
#       起動する距離(ほかのキーも渡ってくるが使わない)
# @within function test:magic/place/tick
$execute if entity @a[distance=..$(radius),gamemode=!spectator,tag=!device_owner] run return run function test:magic/place/fire
$execute if entity @e[tag=enemy,tag=!battle_member,distance=..$(radius),scores={test.status.alive=1}] run return run function test:magic/place/fire
