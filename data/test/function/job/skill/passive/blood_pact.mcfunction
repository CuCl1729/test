#> test:job/skill/passive/blood_pact
# 血魔術師の血の契約: MPの代わりにHPで払う(MP 1 を HP rate% で)。最大MPは0、MP回復速度の分だけHP回復速度が上がる
# @context プレイヤー
# @input
#   macro {rate}
#       MP 1 あたりのHP(%)
# @within function test:job/recalc_trait
$scoreboard players set @s test.job.blood_rate $(rate)
