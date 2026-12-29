#> test:damage/kill
# ターン制の戦闘中の敵は、報酬を手番の終わり(test:battle/turn/proc_all)に渡すので印を付ける
# (倒した敵はこのtickの終わりに消えるため、勝利したときにはもういない。2回目以降は付けない)。
# battle_killed: 戦闘の終わりに battle_member が外れても、test:tick の戦闘の外の報酬(test:battle/reward/field_kill)を二重に渡さない
# @within
#   function test:buff/resource/apply
#   function test:damage/
#   function test:enchant/hit/extra_deal
execute if entity @s[type=!player,tag=enemy,tag=battle_member,tag=!kill] run tag @s add battle_reward_pending
execute if entity @s[type=!player,tag=enemy,tag=battle_member] run tag @s add battle_killed
tag @s[type=!player] add kill

execute if entity @s[type=player,tag=!downed] if dimension test:action run function test:status/downed/start
