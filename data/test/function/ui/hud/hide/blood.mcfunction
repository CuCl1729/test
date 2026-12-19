#> test:ui/hud/hide/blood
# 血の契約(MPの代わりにHPで払う)のある人には MP と反動を出さない
# @context プレイヤー
# @within function test:ui/hud/check
execute if score @s test.job.blood_rate matches 1.. run return 1
return 0
