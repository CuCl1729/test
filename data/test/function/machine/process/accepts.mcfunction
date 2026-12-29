#> test:machine/process/accepts
# machine_work.items[0](搬入口の1スロット)が、この機械の加工(「加工」タブ)の材料かセルなら1、そうでなければ0を返す。
# 素材とエッセンスは id、custom_data の無いアイテムはアイテムの id で、生成した一覧 asset.process_in.<機械> を引く
# @within function test:machine/input/accepts

data modify storage test: machine_work.key set value {machine:"",key:""}
data modify storage test: machine_work.key.machine set from storage test: machine_work.def.id
execute unless data storage test: machine_work.items[0].components."minecraft:custom_data" run data modify storage test: machine_work.key.key set from storage test: machine_work.items[0].id
data modify storage test: machine_work.key.key set from storage test: machine_work.items[0].components."minecraft:custom_data".test.material.kind
data modify storage test: machine_work.key.key set from storage test: machine_work.items[0].components."minecraft:custom_data".test.essence.kind
return run function test:machine/process/accepts_key with storage test: machine_work.key
