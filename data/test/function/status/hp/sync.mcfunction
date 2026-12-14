#> test:status/hp/sync
# HPを書いたら必ず呼ぶ。HPは大きな数(test.status.hp.hi / .lo)。負のHPを0にし、test.status.alive(HP1以上で1、それ以外は0)をそろえる。
# 最大HPでは切らない(最大HPが下がっても今のHPは触らない。回復は自分で切る)。HPの得点が無ければ何もしない
# @context HPを書いた相手
# @public
execute if score @s test.status.hp.hi matches 1.. run return run scoreboard players set @s test.status.alive 1
execute if score @s test.status.hp.hi matches 0 if score @s test.status.hp.lo matches 1.. run return run scoreboard players set @s test.status.alive 1
execute unless score @s test.status.hp.hi matches ..0 run return 0
scoreboard players set @s test.status.hp.hi 0
scoreboard players set @s test.status.hp.lo 0
scoreboard players set @s test.status.alive 0
