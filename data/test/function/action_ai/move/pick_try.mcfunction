#> test:action_ai/move/pick_try
# action_ai_work.moves の先頭の技が届けば 1(execute if function は with を取れないので、ここで渡す)
# @context 敵(実行位置は敵)
# @within function test:action_ai/move/pick_loop

return run function test:action_ai/move/reach with storage test: action_ai_work.moves[0]
