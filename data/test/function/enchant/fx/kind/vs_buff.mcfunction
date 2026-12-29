#> test:enchant/fx/kind/vs_buff
# 相手に buff か or(同じ扱いにするバフ。無ければ buff と同じ)が付いていれば、このヒットのダメージを percent % にする。
# ほかの倍率とは別に掛かる(test:damage/ が会心の直後に呼ぶ)
# @context 当たった相手
# @input
#   macro {buff, or, percent}
# @within function test:enchant/fx/one

function #oh_my_dat:please
scoreboard players set #fx_ok test.temporary 0
$execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.buff_state.ledger[{id:"$(buff)"}] run scoreboard players set #fx_ok test.temporary 1
$execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.buff_state.ledger[{id:"$(or)"}] run scoreboard players set #fx_ok test.temporary 1
execute if score #fx_ok test.temporary matches 0 run return 0
$scoreboard players set #big_p test.temporary $(percent)
function test:damage/set/scale {who:"#victim"}
