#> test:debug/menu/rng_key_build
# 抽選1つの Dialog(storage test: debug_work.dlg)を組み立てる
# @context メニューを開いたプレイヤー
# @input
#   macro {key, label, range}
#       抽選1つぶんの宣言
# @within function test:debug/menu/rng_key

$data modify storage test: debug_work.dlg set value {title:"乱数: $(label)",columns:3,actions:[],inputs:[{type:"minecraft:text",key:"value",label:"値",initial:"0",max_length:11},{type:"minecraft:text",key:"seed",label:"シード",initial:"0",max_length:11}],back:{label:"戻る",cmd:"function test:debug/menu/page/rng"}}
data modify storage test: debug_work.cmds set value []

# 今の状態の行。nbt コンポーネントを表示用のエンティティで解決してから本文にする
$data modify entity @n[tag=text] text set value [{text:"($(range)) ",color:"dark_gray"},{nbt:"debug_work.rng_line.state",storage:"test:",interpret:true,color:"yellow"},{nbt:"debug_work.rng_line.value_label",storage:"test:",interpret:true,color:"yellow"},{nbt:"debug.rng.$(key).value",storage:"test:",color:"yellow"},{nbt:"debug_work.rng_line.seed_label",storage:"test:",interpret:true,color:"aqua"},{nbt:"debug.rng.$(key).seed",storage:"test:",color:"aqua"}]
data modify storage test: debug_work.dlg.body set value [{type:"minecraft:plain_message",contents:""}]
data modify storage test: debug_work.dlg.body[0].contents set from entity @n[tag=text] text

$execute if data storage test: debug_work.rk{fixable:1b} run function test:debug/menu/btn {label:"ランダム",cmd:"function test:debug/rng/set {key:\"$(key)\",mode:\"random\"}"}
$execute if data storage test: debug_work.rk{fixable:1b} run function test:debug/menu/btn {label:"最小",cmd:"function test:debug/rng/set {key:\"$(key)\",mode:\"min\"}"}
$execute if data storage test: debug_work.rk{fixable:1b} run function test:debug/menu/btn {label:"最大",cmd:"function test:debug/rng/set {key:\"$(key)\",mode:\"max\"}"}
# 値・シードの欄を使うボタン($(value) / $(seed) は押したときに欄の値で埋まるので、マクロでない行で置く)
data modify storage test: debug_work.ib set value {label:"値に固定",fn:"test:debug/rng/set_value",input:"value",ph:"$(value)",args:{}}
$data modify storage test: debug_work.ib.args.key set value "$(key)"
execute if data storage test: debug_work.rk{fixable:1b} run function test:debug/menu/btn_in
data modify storage test: debug_work.ib set value {label:"シードを設定",fn:"test:debug/rng/seed",input:"seed",ph:"$(seed)",args:{}}
$data modify storage test: debug_work.ib.args.key set value "$(key)"
function test:debug/menu/btn_in
$function test:debug/menu/btn {label:"再現",cmd:"function test:debug/rng/replay {key:\"$(key)\"}"}

execute unless data storage test: debug_work.rk{fixable:1b} run data remove storage test: debug_work.dlg.inputs[0]
execute unless data storage test: debug_work.rk{fixable:1b} run data modify storage test: debug_work.dlg.body append value {type:"minecraft:plain_message",contents:{text:"固定すると引き直しが終わらなくなるため、シードのみ",color:"dark_gray"}}
