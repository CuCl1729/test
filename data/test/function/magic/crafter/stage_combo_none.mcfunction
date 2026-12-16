#> test:magic/crafter/stage_combo_none
# この段の要素の組み合わせは表のどれにも当たらない(= 未定義)。
# 黙って既定動作に落とさず、不正にする
# @context クラフター本体
# @within function test:magic/crafter/stage_combo
function test:magic/crafter/stage_bad {why:"不正な組み合わせです",add:1}
