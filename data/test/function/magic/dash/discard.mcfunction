#> test:magic/dash/discard
# saddleを先に外してドロップを防ぎ、mannequinは即killしても死亡演技のぶん
# 残ることがあるため、先にDeathTimeを演技終了ぶんまで進めてから消す。
# @context 始末するダッシュ代理
# @within
#   function test:magic/dash/tick
#   function test:magic/owner/rejoin
tag @a remove magic_dash_owner
tag @s remove magic_dash_proxy
tag @s remove dash_join
item replace entity @s saddle with air
data merge entity @s {DeathTime:19s}
kill @s
