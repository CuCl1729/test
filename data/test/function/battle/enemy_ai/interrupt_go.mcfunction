#> test:battle/enemy_ai/interrupt_go
# 割り込みのギミックを出す(手は進めない)
# @context 手番の敵
# @within function test:battle/enemy_ai/interrupt_loop

function test:battle/enemy_ai/act_gimmick with storage test: enemy_ai_work.dispatch_entry
return 1
