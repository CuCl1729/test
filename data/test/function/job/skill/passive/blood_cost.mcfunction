#> test:job/skill/passive/blood_cost
# MPの代わりにHPで払う(MP 1 を HP rate% で)。最大MPは0、反動なし、MP回復不可、HUDのMP表示オフ
# @context プレイヤー
# @input
#   macro {rate}
#       MP 1 あたりのHP(%)
# @within
#   function test:job/recalc_bonus/trait
#   function test:job/recalc_bonus/trait_effect
$scoreboard players set @s test.job.blood_rate $(rate)
