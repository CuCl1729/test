#> test:enchant/fx/run
# 武器の改造と特殊合成の効果(test.ench.fx.<きっかけ> の一覧)を順に起こす。
# 中身はシートの「特殊素材効果」「特殊合成」タブから test:smith/write が武器に入れる
# @context 効果の相手(当たった相手。自分のための効果は #fx_caster の人に掛かる)
# @input
#   macro {path}
#       一覧の場所(storage test: の中)
#   score #fx_caster test.temporary
#       武器の持ち主の OhMyDatID
# @within
#   function test:attack/prepare_damage
#   function test:damage/
#   function test:enchant/hit
#   function test:enchant/hit/kill

$data modify storage test: fx_work.q set from storage test: $(path)
function test:enchant/fx/loop
