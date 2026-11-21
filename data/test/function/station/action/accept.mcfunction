#> test:station/action/accept
# call は呼び出し元の定数。アイテムに書かれた関数やレシピを実行しない。
# @context 台
# @input
#   macro {slot, call}
# @within
#   function test:craft/custom/check_show
#   function test:craft/magic/research/click_top
#   function test:job/station/click_list
#   function test:job/station/click_reset
#   function test:job/station/click_tree
scoreboard players set #station_claimed test.temporary 0
$execute unless data entity @s data.station.buttons.s$(slot) run return 0
$data modify storage test: station_action.ticket set from entity @s data.station.buttons.s$(slot)
$data remove entity @s data.station.buttons.s$(slot)
$data modify storage test: station_action.call set value "$(call)"
function test:station/action/find with storage test: station_action
