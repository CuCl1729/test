#> test:battle/enemy_ai/part/molt_loop
# enemy_ai_work.molt(弱体の定義の一覧)を1つずつ外す
# @context 脱皮する敵
# @within
#   function test:battle/enemy_ai/gimmick/molt
#   function test:battle/enemy_ai/part/molt_loop

execute unless data storage test: enemy_ai_work.molt[0] run return 0
function test:buff/remove with storage test: enemy_ai_work.molt[0]
data remove storage test: enemy_ai_work.molt[0]
function test:battle/enemy_ai/part/molt_loop
