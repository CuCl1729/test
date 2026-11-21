#> test:init/asset/enchant/generated/enchants
# 自動生成: tools/datasheet/generate.ps1。直接編集しない(スプレッドシートを直して再生成する)
# エンチャント(スプレッドシートの「エンチャント」タブ)。asset.enchant.<id> = {id, name, target, weight, max, kind, params}。
# asset.enchant_pool.<weapon|magic> = [{id, upto}] は重みの累計(1〜asset.enchant_total.<…> の目で、upto 以下の最初の行が出る)
# @within function test:init/**

data modify storage test: asset.enchant_pool set value {weapon:[{id:"power",upto:30},{id:"thrift",upto:50},{id:"spread",upto:65},{id:"reach",upto:80},{id:"venom",upto:90},{id:"strike",upto:105},{id:"drain",upto:115}],magic:[{id:"power",upto:30},{id:"thrift",upto:50},{id:"spread",upto:65},{id:"reach",upto:80},{id:"venom",upto:90},{id:"strike",upto:105},{id:"drain",upto:115}]}
data modify storage test: asset.enchant_total set value {weapon:115,magic:115}
data modify storage test: asset.enchant.power set value {id:"power",name:"威力+",target:"weapon_magic",weight:30,max:5,kind:"damage",params:{percent:10}}
data modify storage test: asset.enchant.thrift set value {id:"thrift",name:"MP節約",target:"weapon_magic",weight:20,max:5,kind:"mp",params:{percent:8}}
data modify storage test: asset.enchant.spread set value {id:"spread",name:"範囲+",target:"weapon_magic",weight:15,max:3,kind:"radius",params:{blocks:1,targets:1,rate:50}}
data modify storage test: asset.enchant.reach set value {id:"reach",name:"射程+",target:"weapon_magic",weight:15,max:3,kind:"range",params:{ticks:5}}
data modify storage test: asset.enchant.venom set value {id:"venom",name:"毒の付与",target:"weapon_magic",weight:10,max:3,kind:"on_hit_buff",params:{buff:"poison",stacks:1,chance:20}}
data modify storage test: asset.enchant.strike set value {id:"strike",name:"追加ダメージ",target:"weapon_magic",weight:15,max:5,kind:"extra_damage",params:{element:"physics",amount:300}}
data modify storage test: asset.enchant.drain set value {id:"drain",name:"撃破時回復",target:"weapon_magic",weight:10,max:3,kind:"kill_heal",params:{percent:5}}
