#> test:spawn/egg/add
# 湧き場所を記録し、両マップとも次の確認ですぐ出せるようにする
# @context エッグを使った人
# @input
#   macro {n, enemy, level, x, y, z}
# @within function test:spawn/egg/place
$data modify storage test: spawn_world.point.s$(n) set value {n:$(n),enemy:"$(enemy)",level:$(level),x:$(x),y:$(y),z:$(z)}
$data modify storage test: spawn_world.ids append value {id:"s$(n)"}
$data modify storage test: spawn_world.at."$(x)_$(y)_$(z)" set value "s$(n)"
$data modify storage test: spawn_state.action.s$(n) set value {ready_at:0}
$data modify storage test: spawn_state.turn.s$(n) set value {ready_at:0}
$tellraw @s [{text:"湧き場所を置いた: ",color:"gray"},{text:"Lv.$(level) $(enemy)",color:"white"},{text:" (s$(n))",color:"dark_gray"}]
