#> test:init/asset/ore/generated/ores
# 自動生成: tools/datasheet/generate.ps1。直接編集しない(スプレッドシートを直して再生成する)
# 原石の種類(スプレッドシートの「アイテム」タブの種類「原石」)。asset.ore.<id> = {item, model, name}。item は全種類 minecraft:recovery_compass(バニラの仕組みで使われないもの)、
# 見た目は model(item_model)で変える。作るのは test:item/ore/build {id, rare, stage}。
# asset.ore_ids は全種類のidの一覧(デバッグで配るときに使う)
# @within function test:init/**

data modify storage test: asset.ore.copper set value {item:"minecraft:recovery_compass",model:"minecraft:raw_copper",name:"銅の原石"}
data modify storage test: asset.ore_ids append value "copper"
data modify storage test: asset.ore.iron set value {item:"minecraft:recovery_compass",model:"minecraft:raw_iron",name:"鉄の原石"}
data modify storage test: asset.ore_ids append value "iron"
