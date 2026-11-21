#> test:debug/trace/battle/turn_end
# @context 行動を終えたエンティティ(test:battle/turn_endから)
# @within function test:battle/turn_end

tellraw @a [{text:"[戦闘] ",color:aqua},{text:"手番終了: ",color:gray},{selector:"@s"}]
