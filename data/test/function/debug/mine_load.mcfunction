#> test:debug/mine_load
# 全鉱山の範囲を、test:action と test:turn の両方で forceload する(またはやめる)。
# 鉱脈を置く・消す・調べるデバッグ機能が、もう片方のマップのアマスタを確実に扱えるようにするため。
# forceload はワールドに保存されるので、作業が終わったらやめる。読み込んだ直後は、エンティティが出てくるまで少しかかる
# @context プレイヤー
# @input
#   macro {mode}
#       add(読み込む) / remove(やめる)
# @within
#   function test:debug/check_veins_mine
#   function test:debug/menu/page/mine
#   function test:debug/mine_load
#   function test:debug/vein_loaded

$data modify storage test: debug_work.mine_load_mode set value "$(mode)"
data modify storage test: debug_work.mine_load_queue set from storage test: asset.mine_ids
function test:debug/mine_load_loop
execute if data storage test: debug_work{mine_load_mode:"add"} run function test:debug/menu/link {key:"l0",label:"[やめる]",cmd:"function test:debug/mine_load {mode:remove}"}
execute if data storage test: debug_work{mine_load_mode:"add"} run tellraw @s [{text:"鉱山を読み込んだ(両マップ)。終わったら ",color:gray},{storage:"test:",nbt:"debug_work.link.l0",interpret:true}]
execute if data storage test: debug_work{mine_load_mode:"remove"} run tellraw @s [{text:"鉱山の読み込みをやめた",color:gray}]
