#> test:battle/first_strike/pick
# 戦闘前の投射の自動発動の当たる相手を選ぶ(叩いた敵の一番近い1体、いなければ一番近い fs_foe)
# @context 戦闘を始める一撃を当てたプレイヤー
# @within function test:battle/first_strike/cast

execute as @e[tag=hit,tag=fs_foe,scores={test.status.alive=1},sort=nearest,limit=1] run return run tag @s add battle_target
tag @e[tag=fs_foe,scores={test.status.alive=1},sort=nearest,limit=1] add battle_target
