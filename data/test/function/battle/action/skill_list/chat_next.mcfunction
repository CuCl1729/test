#> test:battle/action/skill_list/chat_next
# [次へ]: 1000 + 次のページ
# @within function test:battle/action/skill_list/chat
scoreboard players operation #slc_p test.temporary = #slc_page test.temporary
scoreboard players add #slc_p test.temporary 1001
data modify storage test: skill_list_chat.nav set value {label:"[次へ]",v:0}
execute store result storage test: skill_list_chat.nav.v int 1 run scoreboard players get #slc_p test.temporary
function test:battle/action/skill_list/chat_button with storage test: skill_list_chat.nav
