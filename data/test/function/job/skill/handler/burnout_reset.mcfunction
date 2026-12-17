#> test:job/skill/handler/burnout_reset
# 自分の反動(test.status.burnout)を 0 にする
# @context 使うプレイヤー
# @within
#   function test:battle/action/job_skill/handler/burnout_reset
#   function test:job/skill/dispatch
scoreboard players set @s test.status.burnout 0
function test:job/skill/cd/start
