#> test:job/skill/blood_no_mp
# 血の契約のあいだはMPを回復するスキルを使えない(消耗品と同じ)。クールダウンは始めない
# @context 使うプレイヤー
# @within
#   function test:battle/action/job_skill/handler/restore
#   function test:job/skill/handler/restore
tellraw @s [{text:"MPを持たない",color:gray}]
return fail
