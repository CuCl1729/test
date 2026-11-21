#> test:battle/action/skill_list/chat_line_show
# @macro n / label
$tellraw @s [{text:"$(n): $(label)",color:"light_purple",click_event:{action:"run_command",command:"/trigger test.battle.active_skill_select set $(n)"}}]
