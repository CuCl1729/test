#> test:buff/clear
# 掛かっているものを全部外す(ダウン時・戦闘の終わり・戦闘状態のリセット)。終了イベントは出る
# @context 対象
# @input
#   macro {reason}
#       外す理由(今は使わない。呼び出し元の目印として受け取る)
# @within
#   function test:battle/close/end
#   function test:battle/close/return_member
#   function test:battle/close/return_member_defeated
#   function test:debug/reset_battle_state
#   function test:status/downed/start
execute if entity @s[type=player] run function test:shield/clear
data modify storage test: buff_runtime.arg set value {op:"clear"}
return run function test:buff/op
