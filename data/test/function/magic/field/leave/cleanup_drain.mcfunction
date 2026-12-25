#> test:magic/field/leave/cleanup_drain
# test:field_cleanup に積んである自分の持ち分を1件ずつ test:magic/field/leave/remove で外し、
# 処理した分だけ記録を減らす。空になったら自分の欄も消す。ほかの人・ほかの場の分は触らない
# @context 戻ってきたプレイヤー
# @input
#   macro {e}
#       その人の通し番号
# @within
#   function test:magic/field/leave/cleanup_drain
#   function test:magic/field/rejoin
$execute unless data storage test: field_cleanup[{e:$(e)}] run return 0

$execute unless data storage test: field_cleanup[{e:$(e)}].pending[0] run return run data remove storage test: field_cleanup[{e:$(e)}]

$data modify storage test: field_work.fid set from storage test: field_cleanup[{e:$(e)}].pending[0].fid
$data modify storage test: field_work.leave.buff set from storage test: field_cleanup[{e:$(e)}].pending[0].buff
data remove storage test: field_work.leave.ench
$data modify storage test: field_work.leave.ench set from storage test: field_cleanup[{e:$(e)}].pending[0].ench
function test:magic/field/leave/remove

$data remove storage test: field_cleanup[{e:$(e)}].pending[0]
$execute if data storage test: field_cleanup[{e:$(e)}].pending[0] run function test:magic/field/leave/cleanup_drain {e:$(e)}
$execute unless data storage test: field_cleanup[{e:$(e)}].pending[0] run data remove storage test: field_cleanup[{e:$(e)}]
