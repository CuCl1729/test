#> test:debug/menu/rng_state
# 抽選1つの今の状態を storage test: debug_work.rng_line に置く(state はランダム/固定の見出し、value_label / seed_label は値・シードの見出し)
# 値・シードは無いと nbt コンポーネントが空になるので、見出しだけを出し分ける。文字列タグを nbt コンポーネントで出すと
# 引用符が付くため、見出しはテキストコンポーネントの compound で持ち、interpret:true で描く
# @context メニューを開いたプレイヤー
# @input
#   macro {key}
#       抽選のキー
# @within
#   function test:debug/menu/rng_key
#   function test:debug/menu/rng_line

data modify storage test: debug_work.rng_line set value {state:{text:"ランダム"},value_label:{text:""},seed_label:{text:""}}
$execute if data storage test: debug.rng.$(key){mode:"min"} run data modify storage test: debug_work.rng_line.state set value {text:"最小に固定"}
$execute if data storage test: debug.rng.$(key){mode:"max"} run data modify storage test: debug_work.rng_line.state set value {text:"最大に固定"}
$execute if data storage test: debug.rng.$(key){mode:"value"} run data modify storage test: debug_work.rng_line.state set value {text:"値に固定"}
$execute if data storage test: debug.rng.$(key){mode:"value"} run data modify storage test: debug_work.rng_line.value_label set value {text:" = "}
$execute if data storage test: debug.rng.$(key).seed run data modify storage test: debug_work.rng_line.seed_label set value {text:" / シード "}
