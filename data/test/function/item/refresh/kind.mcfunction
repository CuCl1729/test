#> test:item/refresh/kind
# storage test: item_ref.e.item を今の版にして storage test: loot.item に置く。直す種類なら 1、それ以外(印・UI・ステータス確認など)は 0。
# id から作れるものは丸ごと作り直し、武器・防具・アクセサリー・魔法は移し替えと説明文の作り直しだけ(名前はそのまま)
# @context プレイヤー(オーバーワールドの 0 0 0 で)
# @within function test:item/refresh/one

data modify storage test: item_ref.d set from storage test: item_ref.e.item.components."minecraft:custom_data"
data remove storage test: loot.item
# ステーション・店・戦闘の UI の物は、本物の id を持っていても本物にしない(取った見本が本物になってしまう)
execute if data storage test: item_ref.d.test.station_ui run return 0
execute if data storage test: item_ref.d.test.button run return 0
execute if data storage test: item_ref.d.test.crafter_ui run return 0
execute if data storage test: item_ref.d.test.shop_ui run return 0
execute if data storage test: item_ref.d.test.battle_item_pick run return 0
execute if data storage test: item_ref.d.test.battle_action run return 0
execute if data storage test: item_ref.d.test.active_skill run return 0
execute if data storage test: item_ref.d.test.magic run return run function test:item/refresh/k/magic
execute if data storage test: item_ref.d.base_status run return run function test:item/refresh/k/gear
execute if data storage test: item_ref.d.equip run return run function test:item/refresh/k/gear
execute if data storage test: item_ref.d.test.rune run return run function test:item/refresh/k/id {out:"rune",path:"rune"}
execute if data storage test: item_ref.d.test.consumable run return run function test:item/refresh/k/id {out:"consumable",path:"consumable"}
execute if data storage test: item_ref.d.test.material.kind run return run function test:item/refresh/k/id {out:"material",path:"material.kind"}
execute if data storage test: item_ref.d.test.essence.kind run return run function test:item/refresh/k/id {out:"material",path:"essence.kind"}
execute if data storage test: item_ref.d.test.pickaxe.id run return run function test:item/refresh/k/id {out:"pickaxe",path:"pickaxe.id"}
execute if data storage test: item_ref.d.test.gather_tool.id run return run function test:item/refresh/k/id {out:"gather_tool",path:"gather_tool.id"}
execute if data storage test: item_ref.d.test.magic_seed run return run function test:item/refresh/k/id {out:"magic_seed",path:"magic_seed"}
execute if data storage test: item_ref.d.test.machine_item run return run function test:item/refresh/k/id {out:"machine_part",path:"machine_item"}
execute if data storage test: item_ref.d.test.ore.kind run return run function test:item/refresh/k/ore
execute if data storage test: item_ref.d.test.coin run return run function test:item/refresh/k/coin
execute if data storage test: item_ref.d.test.egg run return run function test:item/refresh/k/egg
execute if data storage test: item_ref.d.test.factory_key run return run function test:item/refresh/k/plain {out:"factory_key"}
execute if data storage test: item_ref.d.test.scanner run return run function test:item/refresh/k/plain {out:"scanner"}
return 0
