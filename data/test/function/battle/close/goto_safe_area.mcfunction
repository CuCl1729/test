#> test:battle/close/goto_safe_area
# 倒れた参加者を、戦闘が始まった地点に一番近いセーフエリアへ送る。セーフエリアが無ければ、プレイヤーを戦闘が始まった地点へ戻す
# (残った敵とすぐまた戦闘にならないよう、逃げたときと同じく、周りが読み込まれたら離して猶予を付ける: test:battle/action/flee/move)
# @context 戦闘終了時点で死亡している参加者(実行ディメンションは test:turn)
# @input
#   macro {x, y, z}
#       戦闘が始まった地点
# @within function test:battle/close/return_member_defeated

$execute positioned $(x) $(y) $(z) if entity @e[tag=safe_area] run return run tp @s @e[tag=safe_area,sort=nearest,limit=1]
execute unless entity @s[type=player] run return 0
$tp @s $(x) $(y) $(z)
tag @s add flee_pending
tag @s add flee_safe
scoreboard players set @s test.battle.flee_wait 0
