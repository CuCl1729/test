#> test:debug/menu/rng_line
# 乱数の Dialog に、抽選1つのボタン(「<名前>: <ランダム/固定>」)を足す。押すとその抽選の Dialog を開く
# @context メニューを開いたプレイヤー
# @input
#   macro {key, label}
#       抽選1つぶんの宣言
# @within function test:debug/menu/rng_loop

$function test:debug/menu/rng_state {key:"$(key)"}
$function test:debug/menu/btn {label:"",cmd:"function test:debug/menu/rng_key {key:\"$(key)\"}"}
$data modify storage test: debug_work.dlg.actions[-1].label set value {text:"$(label): ",extra:[]}
data modify storage test: debug_work.dlg.actions[-1].label.extra append from storage test: debug_work.rng_line.state
