#> test:gather/egg/remove
# 記録と復活待ちの状態から消し、このマップのエンティティを片付ける。もう片方のマップのものは、
# 読み込まれたときに test:gather/place/check が片付ける(記録に無いため)
# @context 消す採取ポイント(interaction)
# @input
#   macro {point}
#       ポイントのid(ほかのキーも渡ってくるが使わない)
# @within function test:debug/remove_gather
$data remove storage test: gather_world.point.$(point)
$data remove storage test: gather_world.ids[{id:"$(point)"}]
$data remove storage test: gather_state.action.$(point)
$data remove storage test: gather_state.turn.$(point)
function test:gather/place/remove
