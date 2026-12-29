#> test:enchant/fx/one
# 効果1件を、種類ごとの関数に渡す。種類を増やすときは enchant/fx/kind/<種類> を1つ作る
# (生成スクリプトが $(…) を読んで、シートの params を確かめる)
# @context 効果の相手
# @input
#   macro {kind}
# @within function test:enchant/fx/loop

$function test:enchant/fx/kind/$(kind) with storage test: fx_work.e
