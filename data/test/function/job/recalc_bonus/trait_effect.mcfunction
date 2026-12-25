#> test:job/recalc_bonus/trait_effect
# 内部。複合ユニークスキルの1効果({kind, params})を実行する
# @context プレイヤー(oh_my_dat はその人を指している)
# @input
#   macro {kind}
#       基本部品の種類名(job/skill/passive/<kind>)
# @within function test:job/recalc_bonus/trait_effect_loop
$function test:job/skill/passive/$(kind) with storage test: job_work.effect_entry.params
