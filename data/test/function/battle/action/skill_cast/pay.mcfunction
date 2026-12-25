#> test:battle/action/skill_cast/pay
# 組み立て済みの magic.player のMP(反動・魔導掌握込み)をリアルタイムと同じ test:magic/pay で払う。払えたら1。
# 武器の技はその技のMPを先に払ってある(prepaid、test:battle/action/weapon_skill/fire)。
# 足りなければ知らせて0を返し、#battle_mp_short を1にする(メニューから選んだものは手番を使わずに選び直す)
# @context 詠唱者
# @within
#   function test:battle/action/skill_cast/apply_aoe
#   function test:battle/action/skill_cast/apply_projectile
#   function test:battle/action/skill_cast/apply_self
scoreboard players set #battle_mp_short test.temporary 0
execute if data storage test: magic.player{prepaid:1b} run return 1
execute if function test:magic/pay run return 1
scoreboard players set #battle_mp_short test.temporary 1
function test:status/mp/short
return 0
