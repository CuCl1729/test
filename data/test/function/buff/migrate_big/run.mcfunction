#> test:buff/migrate_big/run
# 正本が version 2(大きな数の前)、3(攻撃力だけ)、4(攻撃力と防御力だけ大きな数)なら、段に固定した数値のうち大きな数のものを
# int から {hi,lo} に直して version 5 にする。直すのは大きな数のステータス(asset.big_stat)の stat 行(mode:"add")の value、
# HP・MPの回復・消耗の行(kind:"heal" / "damage")の value、eff.refs の参照値(大きな数のステータスと今のHP・MP)。
# もう {hi,lo} のものはそのまま(何度呼んでも同じ)。version 5 なら何もしない(ステータスを大きな数にするたびに version を上げる)
# @context 受け手(OhMyDat は受け手を指していること)
# @within
#   function test:big/migrate/
#   function test:buff/migrate
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.buff_state{version:2} unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.buff_state{version:3} unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.buff_state{version:4} run return 0

data modify storage test: buff_work.mb set value {groups:[],out:[]}
data modify storage test: buff_work.mb.groups set from storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.buff_state.ledger
function test:buff/migrate_big/group

data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.buff_state.ledger set from storage test: buff_work.mb.out
data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.buff_state.version set value 5
data remove storage test: buff_work.mb
