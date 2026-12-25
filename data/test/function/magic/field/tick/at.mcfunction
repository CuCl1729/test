#> test:magic/field/tick/at
# 場の1tickのうち、位置が決まったあとの処理(周期の発動 → 中にいる人 → 描画 → 効果の間隔)
# @context 場(実行位置は今の場の位置)
# 一定間隔のつなぎ: 次の段は magic.player を書き換えるので、この場の段を読み込む前に起こす
# @within function test:magic/field/tick
execute if entity @s[tag=field_periodic,scores={test.periodic.count=1..}] run scoreboard players remove @s test.periodic.timer 1
execute if entity @s[tag=field_periodic,scores={test.periodic.count=1..,test.periodic.timer=..0}] run function test:magic/field/periodic

data modify storage test: magic.player set from entity @s data.field

# 出入り(バフの付け外し)は毎 tick
function test:magic/field/member/members with storage test: magic.player.aoe

# 範囲は4 tickごとに描き続ける(すぐ消える粒なので、間を空けても途切れて見えない)
scoreboard players operation #field_draw test.temporary = @s test.device.life
scoreboard players operation #field_draw test.temporary %= #4 test.constant
execute if score #field_draw test.temporary matches 0 run function test:magic/field/draw
# ダメージ・回復はパルスの間隔ごと
scoreboard players remove @s test.device.timer 1
execute if score @s test.device.timer matches 1.. run return 0
execute store result score @s test.device.timer run data get storage test: magic.player.continuous.period

function test:magic/field/pulse
