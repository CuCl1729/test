#> test:smith/fuse/special/warn
# 改造だけ足りない組のとき、1回目は合成せずにヒントを出す(2本目が無くなってからでは遅いため)。
# 2本目に印を付け、もう一度押したら普通に合成する
# @context 鍛冶台のマーカー(at 樽)
# @within function test:smith/fuse

data modify block ~ ~ ~ Items[{Slot:10b}].components."minecraft:custom_data".test.hinted set value 1b
tellraw @a[tag=station_user,limit=1] {storage:"test:",nbt:"smith.hint",interpret:true,color:"light_purple",italic:true}
tellraw @a[tag=station_user,limit=1] {text:"もう一度押すと、このまま合成",color:"gray"}
data remove storage test: smith
