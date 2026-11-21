#> test:battle/action/job_skill/handler/self_buff
# バフ系は文脈に依存しないため実装をリアルタイムと共有し、最後にターンを終える
# @context 詠唱者(手番)
# @input
#   macro {buff_id, stacks}
#       このスキルのparamsがそのままmacro展開されている
# @within function test:battle/action/job_skill_dispatch

$function test:job/skill/handler/self_buff {buff_id:"$(buff_id)",stacks:$(stacks)}

function test:battle/turn_end
