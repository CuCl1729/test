#> test:magic/dash/ack
# test:magic/dash_ack エンチャントのminecraft:tick効果からだけ呼ばれる。
# ここではスコアを立てるだけ(data modify/mergeで@sのNBTを読み直すと、reload時に
# Motionが1軸あたり10を超える値で0へ戻されてしまう=impulseで動かした分が消えるため、NBTには触れない)。
# @context ダッシュ代理
# @within * test:magic/dash_ack
scoreboard players set @s test.dash.ready 1
