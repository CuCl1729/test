#> test:battle/action/skill_list/chat_line
# skill_list_chat.q[0] を1行出す(番号 = #slc_i + 1)
# @within function test:battle/action/skill_list/chat_loop
data modify storage test: skill_list_chat.line.label set from storage test: skill_list_chat.q[0].label
execute store result storage test: skill_list_chat.line.n int 1 run scoreboard players add #slc_i test.temporary 1
scoreboard players remove #slc_i test.temporary 1
function test:battle/action/skill_list/chat_line_show with storage test: skill_list_chat.line
