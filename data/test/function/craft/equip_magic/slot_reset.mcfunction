#> test:craft/equip_magic/slot_reset
# 枠を {event, kind} だけに作り直す(前の中身の magic・item・rune・status を残さないため)。
# eventは作るときに抽選した値なので、入れ替えても残す。
# 前の中身がルーンなら、そのidを equip_magic_work.returns に控える(装備を渡し終えた後に test:craft/equip_magic/craft が返す)
# @input
#   macro {index, kind}
#       枠の番号 / kind: これから入れるものの種類("magic" / "rune" / "item")
# @within
#   function test:craft/equip_magic/apply_item_def
#   function test:craft/equip_magic/apply_magic
#   function test:craft/equip_magic/apply_rune_def

$data modify storage test: equip_magic_work.old set from storage test: loot.item.components."minecraft:custom_data".equip.procs[$(index)]
execute if data storage test: equip_magic_work.old{kind:"rune"} run data modify storage test: equip_magic_work.returns append from storage test: equip_magic_work.old.rune

$data modify storage test: loot.item.components."minecraft:custom_data".equip.procs[$(index)] set value {kind:"$(kind)"}
$data modify storage test: loot.item.components."minecraft:custom_data".equip.procs[$(index)].event set from storage test: equip_magic_work.old.event
