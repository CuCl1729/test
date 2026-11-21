#> test:battle/action/skill_list/chat_button
# @input
#   macro {label, v}
#       ボタンの文字と、押したときの test.battle.active_skill_select の値
# @within
#   function test:battle/action/skill_list/chat_next
#   function test:battle/action/skill_list/chat_prev
$tellraw @s [{text:"$(label)",color:"aqua",click_event:{action:"run_command",command:"/trigger test.battle.active_skill_select set $(v)"}}]
