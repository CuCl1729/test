#> test:quest/hit/reach
# (メインは、パーティの誰か1人が入ればよい。状態は共有なので、入った人として処理する)
# @context 範囲の中にいるプレイヤー(毎秒、test:quest/generated/reach から)
# @input
#   macro {id, stage, need}
#       場所に行く段階
# @within function test:quest/generated/reach

function #oh_my_dat:please
$function test:quest/hit/hit {id:"$(id)",stage:$(stage),need:$(need),add:1}
