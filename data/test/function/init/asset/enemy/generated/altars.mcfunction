#> test:init/asset/enemy/generated/altars
# 自動生成: tools/datasheet/generate.ps1。直接編集しない(スプレッドシートを直して再生成する)
# 祭壇の宣言(スプレッドシートの「祭壇」タブ)。asset.altar.<id> = {name, enemy, main:{id, name, n}, extra:[{id, lv}]}。
# main の素材が n 個そろうと enemy を呼び、extra の素材は1個ごとにレベルを lv 上げる(test:altar/)。asset.altar_ids は全部のid
# @within function test:init/**

data modify storage test: asset.altar set value {}
data modify storage test: asset.altar_ids set value []
data modify storage test: asset.altar.serpent set value {name:"大蛇の祭壇",enemy:"serpent",main:{id:"night_fish",name:"夜の魚",n:3},extra:[{id:"steel",lv:1},{id:"mana_crystal",lv:1},{id:"serpent_steel",lv:10}]}
data modify storage test: asset.altar_ids append value "serpent"
