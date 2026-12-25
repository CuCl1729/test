#> test:job/skill/cd/battle_end
# 戦闘が終わったら、ターン制で数えていたクールダウンを消す
# @context 戦闘から戻るプレイヤー
# @within
#   function test:battle/close/return_member
#   function test:battle/close/return_member_defeated
function #oh_my_dat:please
data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.cd_turn
