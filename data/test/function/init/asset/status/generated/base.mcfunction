#> test:init/asset/status/generated/base
# 自動生成: tools/datasheet/generate.ps1。直接編集しない(スプレッドシートを直して再生成する)
# 初期の能力値(スプレッドシートの「プレイヤー初期値」タブ。内部の値)。
# test:init/asset/status/vanilla(初めて入ったとき)と test:init/(/reload のとき今いるプレイヤー全員)が呼ぶ
# @context プレイヤー
# @within function test:init/**

scoreboard players set @s test.status.base.atk.hi 0
scoreboard players set @s test.status.base.atk.lo 500
scoreboard players set @s test.status.base.def.hi 0
scoreboard players set @s test.status.base.def.lo 250
scoreboard players set @s test.status.base.hp_max.hi 0
scoreboard players set @s test.status.base.hp_max.lo 5000
scoreboard players set @s test.status.base.mp_max.hi 0
scoreboard players set @s test.status.base.mp_max.lo 2000
scoreboard players set @s test.status.base.crit_rate 500
scoreboard players set @s test.status.base.crit_damage 15000
scoreboard players set @s test.status.base.effect_damage 2000
scoreboard players set @s test.status.base.magic_efficiency 100
scoreboard players set @s test.status.base.divergence 100
scoreboard players set @s test.status.base.hp_regene.hi 0
scoreboard players set @s test.status.base.hp_regene.lo 500
scoreboard players set @s test.status.base.mp_regene.hi 0
scoreboard players set @s test.status.base.mp_regene.lo 200
