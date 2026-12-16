#> test:magic/crafter/stage_bad
# 段を不正にする。最初の理由だけを「N段: <理由>」で registry_work.invalid_reason に残す(魔法台が出す)
# @input
#   macro {why, add}
#       why  理由
#       add  積み終わった段の数に足す数(積む前の段なら1、積んだ後なら0)
# @within
#   function test:magic/crafter/stage_assemble
#   function test:magic/crafter/stage_close
#   function test:magic/crafter/stage_combo_none
#   function test:magic/crafter/stage_link
#   function test:magic/crafter/stage_link_check
#   function test:magic/crafter/stage_requires_flag
scoreboard players set #stage_invalid test.temporary 1
execute if data storage test: registry_work.invalid_reason run return 0
execute store result score #bad_n test.temporary run data get storage test: registry_work.stages
$scoreboard players add #bad_n test.temporary $(add)
$data modify storage test: registry_work.bad set value {why:"$(why)"}
execute store result storage test: registry_work.bad.n int 1 run scoreboard players get #bad_n test.temporary
function test:magic/crafter/stage_bad_text with storage test: registry_work.bad
