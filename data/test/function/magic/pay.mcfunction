#> test:magic/pay
# magic.player.cost の消費MPを払う。反動(burnout)のぶん高くなり、払った量×10÷魔導掌握が反動に加わる。
# MPが足りなければ何も払わずに fail、払えたら 1 を返す(リアルタイムの test:magic/ とターン制の両方で使う)
# @context 詠唱者
# @within
#   function test:action/cast
#   function test:battle/action/skill_cast/apply_aoe
#   function test:battle/action/skill_cast/apply_projectile
#   function test:battle/action/skill_cast/apply_self

execute store result score #pay_cost test.temporary run data get storage test: magic.player.cost
function test:status/refresh {status:"magic_efficiency"}
scoreboard players operation #cost test.status.magic_efficiency = @s test.status.magic_efficiency

scoreboard players operation #pay_cost test.temporary += @s test.status.burnout
scoreboard players operation #big_x test.temporary = #pay_cost test.temporary
execute unless function test:status/mp/spend run return fail
# 血の契約で払ったときは反動を増やさない
execute if score @s test.job.blood_rate matches 1.. run return 1
scoreboard players operation #pay_cost test.temporary *= #10 test.constant
scoreboard players operation #pay_cost test.temporary /= #cost test.status.magic_efficiency
scoreboard players operation @s test.status.burnout += #pay_cost test.temporary
return 1
