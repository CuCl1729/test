#> test:battle/action/skill_list/chat_prev
# [前へ]: 1000 + 前のページ
# @within function test:battle/action/skill_list/chat
scoreboard players operation #slc_p test.temporary = #slc_page test.temporary
scoreboard players remove #slc_p test.temporary 1
scoreboard players add #slc_p test.temporary 1000
data modify storage test: skill_list_chat.nav set value {label:"[前へ]",v:0}
execute store result storage test: skill_list_chat.nav.v int 1 run scoreboard players get #slc_p test.temporary
function test:battle/action/skill_list/chat_button with storage test: skill_list_chat.nav
