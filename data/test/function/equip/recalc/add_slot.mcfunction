#> test:equip/recalc/add_slot
# その部位の防具の能力を足し、シリーズを控える
# @context プレイヤー
# @input
#   macro {slot}
#       防具の部位(head/chest/legs/feet)
# @within function test:equip/recalc

$data modify storage test: equip_work.item set from storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].player_data.equipment.$(slot).components."minecraft:custom_data"
# 自動発動の枠を見分けるキー("<部位>_<枠番号>")の部位の部分
$data modify storage test: equip_work.part set value "$(slot)"
function test:equip/recalc/add_item

# セット効果の部位数を数えるため、シリーズidを控える(数えるときに{id}で絞れるようcompoundにしておく)
execute if data storage test: equip_work.item.equip.set run data modify storage test: equip_work.sets append value {id:""}
execute if data storage test: equip_work.item.equip.set run data modify storage test: equip_work.sets[-1].id set from storage test: equip_work.item.equip.set
