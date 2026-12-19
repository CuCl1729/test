#> test:debug/trace/battle/flee
# 逃げた先を敵から離せたかと、自分と一番近い敵の位置を出す
# @context 逃げてフィールドに戻ったプレイヤー(test:battle/action/flee_wait で離した後、その場で)
# @within function test:battle/action/flee_move

execute if score #flee_moved test.temporary matches 1 run tellraw @a [{text:"[戦闘] ",color:aqua},{text:"逃げた先: 敵から離した",color:gray}]
execute unless score #flee_moved test.temporary matches 1 run tellraw @a [{text:"[戦闘] ",color:aqua},{text:"逃げた先: 立てる所がなく、その場に残る",color:gray}]
tellraw @a [{text:"  自分 ",color:gray},{entity:"@s",nbt:"Pos",color:white},{text:" / 敵 ",color:gray},{entity:"@n[tag=enemy,tag=!battle_member,distance=..32]",nbt:"Pos",color:white}]
