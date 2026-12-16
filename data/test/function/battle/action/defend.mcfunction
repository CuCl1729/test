#> test:battle/action/defend
# 防御力を底上げするバフを自分に付与する
# @context 防御を選んだ行動者(プレイヤー・敵どちらも共通)
# @within
#   function test:battle/enemy_ai/decide
#   function test:battle/enemy_ai/pattern_step
#   function test:battle/turn_timeout
#   function test:battle/ui/chat_select
#   function test:battle/ui/item_select

function test:buff/apply {id:"guard",stacks:1}

function test:battle/turn_end