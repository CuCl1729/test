#> test:init/asset/machine
# 機械(3×3×3 のマルチブロック)のレジストリ。手書き(筐体の種類と性能だけはスプレッドシートの「筐体」タブから生成)。
#
# asset.machine_item.<id> = {item, name, kind}: 組み立てに使うアイテム。作るのは test:item/machine/build {id}
#   kind "place":  置けるブロック(custom_data と名前だけ)。機械は工場(test:factory。サバイバル)で普通に置いて組み立てる。
#                  工場の中で壊すと同じもの(custom_data・名前が一致)が落ちるよう、そのブロックのルートテーブルを上書きしてある
#                  (data/minecraft/loot_table/blocks/<ブロック>.json。工場の外ではバニラと同じものが落ちる。中身を変えるときは両方そろえる)
#   kind "wrench": レンチ。工場で #test:machine_breakable(筐体・搬入口・搬出口・核)をすぐ壊せて、正しい道具として落とす。耐久値は減らない
#   筐体のアイテム(casing_<筐体のid>)は init/asset/machine/generated/casings が足す。ホッパーは普通のホッパーを使う
# @within function test:init/asset/

data modify storage test: asset.machine_item set value {}
data modify storage test: asset.machine_item_ids set value []

data modify storage test: asset.machine_item.port_in set value {item:"minecraft:dropper",name:"搬入口",kind:"place"}
data modify storage test: asset.machine_item.port_out set value {item:"minecraft:dispenser",name:"搬出口",kind:"place"}
data modify storage test: asset.machine_item.wrench set value {item:"minecraft:iron_hoe",name:"レンチ",kind:"wrench"}
data modify storage test: asset.machine_item_ids set value ["port_in","port_out","wrench"]

# 筐体: asset.casing.<id> = {block, name, speed, by_bonus, fuel_use} と asset.casing_ids(スプレッドシートの「筐体」タブから生成)
data modify storage test: asset.casing set value {}
data modify storage test: asset.casing_ids set value []
function test:init/asset/machine/generated/casings

# 機械の形: 核が中心の 3×3×3。外側の26か所(asset.machine_shell の {x,y,z} は核からのずれ)は、
# どこも「筐体」(全部同じ種類)・「搬入口」(#test:machine_inputs)・「搬出口」(#test:machine_outputs)のどれか。
# 搬入口と搬出口はそれぞれ1つ以上。搬出口は、置いたときの向き(facing)の隣に成果物を出す(機械の内側を向いたものは数えない)
data modify storage test: asset.machine_shell set value [\
  {x:-1,y:-1,z:-1},{x:0,y:-1,z:-1},{x:1,y:-1,z:-1},{x:-1,y:-1,z:0},{x:0,y:-1,z:0},{x:1,y:-1,z:0},{x:-1,y:-1,z:1},{x:0,y:-1,z:1},{x:1,y:-1,z:1},\
  {x:-1,y:0,z:-1},{x:0,y:0,z:-1},{x:1,y:0,z:-1},{x:-1,y:0,z:0},{x:1,y:0,z:0},{x:-1,y:0,z:1},{x:0,y:0,z:1},{x:1,y:0,z:1},\
  {x:-1,y:1,z:-1},{x:0,y:1,z:-1},{x:1,y:1,z:-1},{x:-1,y:1,z:0},{x:0,y:1,z:0},{x:1,y:1,z:0},{x:-1,y:1,z:1},{x:0,y:1,z:1},{x:1,y:1,z:1}\
]

# asset.machine.<id> = 機械の定義。置くのはスポーンエッグ(test:machine/give_egg)、動かすのは test:machine/tick_second(1秒ごと)
#   name:          表示名(頭上の表示とエッグの名前)
#   core:          核のブロック(#test:machine_cores に入れる)。機械の種類は核だけで決まる
#   kind:          "pre"(前処理: 原石を加工途中の原石にする)/ "smelt"(仕上げ: 素材にする)/ なし(原石を受け付けない)。
#                  どの機械も、スプレッドシートの「加工」タブの行(素材と液体の加工)を足せる
#   stage:         前処理のみ。何段階目の加工途中の原石を作るか(1から)。stage がちょうど1つ前のものだけ受け付ける
#   stage_prefix:  前処理のみ。加工途中の原石の名前の頭に付ける言葉
#   stage_model:   前処理のみ。加工途中の原石の見た目(item_model)
#   fluid:         前処理のみ。原石1個ごとに使う液体 {id, n}(n はセル何個分か)
#   time:          原石1回の処理にかかる秒数(筐体の処理速度 100% のとき)

data modify storage test: asset.machine set value {}
data modify storage test: asset.machine_ids set value []

data modify storage test: asset.machine.crusher set value {name:"粉砕機",core:"minecraft:lodestone",kind:"pre",stage:1,stage_prefix:"砕いた",stage_model:"minecraft:glowstone_dust",time:4}
data modify storage test: asset.machine_ids append value "crusher"

data modify storage test: asset.machine.smelter set value {name:"精錬炉",core:"minecraft:waxed_chiseled_copper",kind:"smelt",time:8}
data modify storage test: asset.machine_ids append value "smelter"

data modify storage test: asset.machine.washer set value {name:"洗浄槽",core:"minecraft:dark_prismarine",kind:"pre",stage:2,stage_prefix:"洗った",stage_model:"minecraft:raw_gold",fluid:{id:"water",n:1},time:6}
data modify storage test: asset.machine_ids append value "washer"

data modify storage test: asset.machine.centrifuge set value {name:"遠心分離機",core:"minecraft:chiseled_tuff_bricks",kind:"pre",stage:3,stage_prefix:"選り分けた",stage_model:"minecraft:blaze_powder",time:8}
data modify storage test: asset.machine_ids append value "centrifuge"

data modify storage test: asset.machine.extractor set value {name:"抽出機",core:"minecraft:chiseled_polished_blackstone"}
data modify storage test: asset.machine_ids append value "extractor"

data modify storage test: asset.machine.still set value {name:"蒸留塔",core:"minecraft:chiseled_quartz_block"}
data modify storage test: asset.machine_ids append value "still"

data modify storage test: asset.machine.alloy set value {name:"合金炉",core:"minecraft:gilded_blackstone"}
data modify storage test: asset.machine_ids append value "alloy"

data modify storage test: asset.machine.cooler set value {name:"冷却槽",core:"minecraft:blue_ice"}
data modify storage test: asset.machine_ids append value "cooler"

# 加工途中の原石の名前の頭と見た目: asset.ore_stage.s<段階> = {prefix, model}。前処理の機械の stage_prefix / stage_model から作る
# (test:item/ore/build {id, rare, stage} が読む)
data modify storage test: asset.ore_stage set value {}
data modify storage test: machine_work.index_queue set from storage test: asset.machine_ids
function test:init/asset/machine/stage_loop
