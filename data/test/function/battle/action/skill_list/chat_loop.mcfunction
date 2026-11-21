#> test:battle/action/skill_list/chat_loop
# skill_list_chat.q を先頭から見て、今のページ(#slc_from 以上 #slc_to 未満)のものを1行ずつ出す。番号は1から
# @within
#   function test:battle/action/skill_list/chat
#   function test:battle/action/skill_list/chat_loop
execute unless data storage test: skill_list_chat.q[0] run return 0
execute if score #slc_i test.temporary >= #slc_from test.temporary if score #slc_i test.temporary < #slc_to test.temporary run function test:battle/action/skill_list/chat_line
data remove storage test: skill_list_chat.q[0]
scoreboard players add #slc_i test.temporary 1
function test:battle/action/skill_list/chat_loop
