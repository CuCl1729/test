#> test:ui/bar/show
# メッセージ(storage test: bar_msg.p<pid>)と HUD をアクションバーに出す
# @context プレイヤー(oh_my_dat はこのプレイヤーを指していること)
# @input
#   macro {pid}
#       このプレイヤーの test.pid
# @within function test:ui/bar/
$title @s actionbar [{text:""},{storage:"test:",nbt:"bar_msg.p$(pid)",interpret:true},{storage:"oh_my_dat:",nbt:"_[-4][-4][-4][-4][-4][-4][-4][-4].test.hud.line",interpret:true}]
