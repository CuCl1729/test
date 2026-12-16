#> test:init/axis
# Axis(scan/circle が2体の回転を組み合わせて座標を出す)を、ちょうど2体にする。数が合っていれば何もしない。
# ワールドを開いた直後は load がエンティティの読み込みより先に走り、古い2体を消し損ねて4体になることがあるため、毎秒も確かめる
# @context 任意
# @within
#   function test:init/
#   function test:tick

execute store result score #axis_n test.temporary if entity @e[type=armor_stand,tag=Axis]
execute if score #axis_n test.temporary matches 2 run return 0
kill @e[tag=Axis]
execute in minecraft:overworld run summon armor_stand 0.0 0.0 0.0 {Tags:[Axis],Marker:1b}
execute in minecraft:overworld run summon armor_stand 0.0 0.0 0.0 {Tags:[Axis],Marker:1b}
