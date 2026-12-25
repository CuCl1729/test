#> test:magic/field/leave/remove
# field_work.leave.buff に覚えてあるぶん(= この場が掛けたぶん)だけ外す。
# 毒のような不利な効果もここで一緒に終わる。既に受けたダメージ・回復は取り消さない
# @context 場から出た相手
# @within
#   function test:magic/field/leave/cleanup_drain
#   function test:magic/field/leave/one
data modify storage test: field_work.rm set value []
data modify storage test: field_work.rm set from storage test: field_work.leave.buff
function test:magic/field/leave/remove_loop
# エンチャントの命中時の効果で付いたぶん(鍵 ef<場の番号>)
data modify storage test: field_work.rm set value []
data modify storage test: field_work.rm set from storage test: field_work.leave.ench
function test:magic/field/leave/remove_ench_loop
