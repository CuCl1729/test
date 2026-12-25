#> test:battle/action/job_skill/handler/burnout_reset
# @context 手番のプレイヤー
# @within function test:battle/action/job_skill/dispatch
tellraw @a[distance=..64] ["",{selector:"@s"},{text:" のスキル！",color:gold}]
function test:job/skill/handler/burnout_reset
function test:battle/turn_end
