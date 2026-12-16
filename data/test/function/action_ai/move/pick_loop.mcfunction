#> test:action_ai/move/pick_loop
# action_ai_work.moves の先頭が届けば 1。届かなければ外して次へ
# @context 敵(実行位置は敵)
# @within
#   function test:action_ai/move/pick
#   function test:action_ai/move/pick_loop

execute unless data storage test: action_ai_work.moves[0] run return fail
execute if function test:action_ai/move/pick_try run return 1
data remove storage test: action_ai_work.moves[0]
return run function test:action_ai/move/pick_loop
