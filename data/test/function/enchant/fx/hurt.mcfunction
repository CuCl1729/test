#> test:enchant/fx/hurt
# ダメージを受けたとき、手に持っている武器の「被弾時」の効果を起こす。
# 自分の手番の間は行動アイテムを持っているので対象外(その間に test:damage/ を受けることは無い)
# @context ダメージを受けて生きているプレイヤー
# @within function test:damage/

function #oh_my_dat:please
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].player_data.SelectedItem.components."minecraft:custom_data".test.ench.fx.hurt[0] run return 0
data modify storage test: fx_work.q set from storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].player_data.SelectedItem.components."minecraft:custom_data".test.ench.fx.hurt
scoreboard players operation #fx_caster test.temporary = @s OhMyDatID
function test:enchant/fx/loop
