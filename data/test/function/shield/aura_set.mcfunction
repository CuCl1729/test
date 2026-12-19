#> test:shield/aura_set
# 上がり分を書き換え、そのステータスを作り直す
# @context プレイヤー
# @input
#   macro {status, v}
#       v: 新しい値を持つ test.temporary のフェイクプレイヤー
# @within function test:shield/aura
$scoreboard players operation @s test.aura.$(status) = $(v) test.temporary
$function test:status/refresh {status:"$(status)"}
