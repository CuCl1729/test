#> test:buff/tick_second_all
# 1秒に1回、test:tick から呼ばれる。バフの継続時間を1秒ぶん進める
#
# ターン制のマップ(test:turn とその戦闘用アリーナ test:arena)では時間経過で進めない。
# そちらは保持者の手番終了時に10秒ぶん進める(test:battle/turn_end 参照)。
# status/regene/ が毎秒の自動回復を止めているのと同じ考え方
#
# @e / @a は位置の条件(distance など)が無いとディメンションを問わず全員を拾う
# (「execute in」だけでは絞れない)。そのため全員を拾ってから、居場所で除外する。
#
# 「unless dimension」が見るのは@sの居場所ではなく“実行中の”ディメンションなので、
# asの後に必ずat @sを挟むこと。これが無いとtest:tickの実行位置(オーバーワールド)のまま判定され、
# 条件が常に真になってアリーナ内でも毎秒減ってしまう
# @within function test:tick

execute as @e[tag=buffed] at @s unless dimension test:turn unless dimension test:arena run function test:buff/tick_second
# シールドの残り時間(バフと同じく、ターン制のマップでは時間では減らない)
scoreboard players set #buff_step test.buff.work 1
execute as @a[scores={test.shield.time=1..}] at @s unless dimension test:turn unless dimension test:arena run function test:shield/step
