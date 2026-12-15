#> test:debug/vein_loaded
# test:action と test:turn の両方でその位置が読み込まれていれば 1 を返す。
# 読み込まれていないマップがあれば、[鉱山を読み込む](test:debug/mine_load)を出して 0 を返す。
# 読み込まれていない場所では、アマスタを探すことも消すことも確実にはできないため
# @context プレイヤー
# @input
#   macro {x, y, z}
#       ブロックの座標
# @within
#   function test:debug/remove_vein
#   function test:debug/vein_fix_place
#   function test:debug/vein_fix_remove
#   function test:debug/vein_put

$execute in test:action unless loaded $(x) $(y) $(z) run function test:debug/menu/link {key:"l0",label:"[鉱山を読み込む]",cmd:"function test:debug/mine_load {mode:add}"}
$execute in test:action unless loaded $(x) $(y) $(z) run tellraw @s [{text:"test:action が読み込まれていない ",color:red},{storage:"test:",nbt:"debug_work.link.l0",interpret:true}]
$execute in test:turn unless loaded $(x) $(y) $(z) run function test:debug/menu/link {key:"l1",label:"[鉱山を読み込む]",cmd:"function test:debug/mine_load {mode:add}"}
$execute in test:turn unless loaded $(x) $(y) $(z) run tellraw @s [{text:"test:turn が読み込まれていない ",color:red},{storage:"test:",nbt:"debug_work.link.l1",interpret:true}]
$execute in test:action unless loaded $(x) $(y) $(z) run return 0
$execute in test:turn unless loaded $(x) $(y) $(z) run return 0
return 1
