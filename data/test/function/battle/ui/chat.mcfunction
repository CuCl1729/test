#> test:battle/ui/chat
# チャットのクリックで行動を選択させる
# @context 現在手番のプレイヤー
# @within
#   function test:battle/action/flee_refused
#   function test:battle/action/item
#   function test:battle/action/mp_short
#   function test:battle/action/no_target
#   function test:battle/action/passive_refused
#   function test:battle/action/skill_cast/refused
#   function test:battle/open_player_turn

scoreboard players set @s test.battle.chat_select 0
scoreboard players enable @s test.battle.chat_select

tellraw @s [{text:"あなたの番です。行動を選択してください",color:yellow}]
tellraw @s [{text:"[攻撃]",color:red,click_event:{action:"run_command",command:"/trigger test.battle.chat_select set 1"}}]
tellraw @s [{text:"[スキル]",color:light_purple,click_event:{action:"run_command",command:"/trigger test.battle.chat_select set 2"}}]
tellraw @s [{text:"[アイテム]",color:green,click_event:{action:"run_command",command:"/trigger test.battle.chat_select set 3"}}]
tellraw @s [{text:"[防御]",color:aqua,click_event:{action:"run_command",command:"/trigger test.battle.chat_select set 4"}}]
tellraw @s [{text:"[逃げる]",color:gray,click_event:{action:"run_command",command:"/trigger test.battle.chat_select set 5"}}]
