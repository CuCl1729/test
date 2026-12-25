#> test:debug/trace/battle/end
# @context 勝敗を判定したエンティティ(test.battle.idを持つ)
# @input
#   macro {result}
#       勝利 | 敗北
# @within
#   function test:battle/close/end_defeat
#   function test:battle/close/end_victory

$tellraw @a [{text:"[戦闘] ",color:aqua},{text:"終了: ID ",color:gray},{score:{name:"@s",objective:"test.battle.id"},color:white},{text:" $(result)",color:white}]
