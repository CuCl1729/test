#> test:buff/migrate_big
# 正本が version 2 なら、段に固定した数値のうち大きな数のステータス(asset.big_stat)のものを
# int から {hi,lo} に直して version 3 にする。直すのは stat 行(mode:"add")の value と、eff.refs の参照値。
# もう {hi,lo} のものはそのまま(何度呼んでも同じ)。version 3 なら何もしない
# @context 受け手(OhMyDat は受け手を指していること)
# @within function test:buff/migrate
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.buff_state{version:2} run return 0

data modify storage test: buff_work.mb set value {groups:[],out:[]}
data modify storage test: buff_work.mb.groups set from storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.buff_state.ledger
function test:buff/migrate_big/group

data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.buff_state.ledger set from storage test: buff_work.mb.out
data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.buff_state.version set value 3
data remove storage test: buff_work.mb
