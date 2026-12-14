#> test:init/generated/stat_scores
# 自動生成: tools/datasheet/generate.ps1。直接編集しない(スプレッドシートを直して再生成する)
# ステータスごとのスコア(init/scoreboard の test.status.base.<名前> の一覧から作る)。test:init/scoreboard が呼ぶ
#   test.buff.m.<名前>     バフの乗率の合計(×10000。0なら加算だけの昔どおりの挙動)
#   test.buff.flat.<名前>  純粋な固定値の行だけの合計(参照値 R。式の add も m の寄与も入らない)
#   test.status.gear.<名前> 装備だけから作る取り分のキャッシュ(職業・レベルのボーナスは入れない。test:status/gear)
# 大きな数のステータス(init/scoreboard で test.status.base.<名前>.hi / .lo のもの)は flat と gear も .hi / .lo の組。
# asset.big_stat.<名前> と asset.big_add.<名前>_add がその印(装備の集計 test.equip.<名前>_add も組になる)
# @within function test:init/**

scoreboard objectives add test.buff.m.atk dummy
scoreboard objectives add test.buff.flat.atk.hi dummy
scoreboard objectives add test.buff.flat.atk.lo dummy
scoreboard objectives add test.status.gear.atk.hi dummy
scoreboard objectives add test.status.gear.atk.lo dummy
scoreboard objectives add test.buff.m.def dummy
scoreboard objectives add test.buff.flat.def.hi dummy
scoreboard objectives add test.buff.flat.def.lo dummy
scoreboard objectives add test.status.gear.def.hi dummy
scoreboard objectives add test.status.gear.def.lo dummy
scoreboard objectives add test.buff.m.hp_max dummy
scoreboard objectives add test.buff.flat.hp_max.hi dummy
scoreboard objectives add test.buff.flat.hp_max.lo dummy
scoreboard objectives add test.status.gear.hp_max.hi dummy
scoreboard objectives add test.status.gear.hp_max.lo dummy
scoreboard objectives add test.buff.m.crit_rate dummy
scoreboard objectives add test.buff.flat.crit_rate dummy
scoreboard objectives add test.status.gear.crit_rate dummy
scoreboard objectives add test.buff.m.crit_damage dummy
scoreboard objectives add test.buff.flat.crit_damage dummy
scoreboard objectives add test.status.gear.crit_damage dummy
scoreboard objectives add test.buff.m.effect_damage dummy
scoreboard objectives add test.buff.flat.effect_damage dummy
scoreboard objectives add test.status.gear.effect_damage dummy
scoreboard objectives add test.buff.m.magic_efficiency dummy
scoreboard objectives add test.buff.flat.magic_efficiency dummy
scoreboard objectives add test.status.gear.magic_efficiency dummy
scoreboard objectives add test.buff.m.mp_max dummy
scoreboard objectives add test.buff.flat.mp_max.hi dummy
scoreboard objectives add test.buff.flat.mp_max.lo dummy
scoreboard objectives add test.status.gear.mp_max.hi dummy
scoreboard objectives add test.status.gear.mp_max.lo dummy
scoreboard objectives add test.buff.m.divergence dummy
scoreboard objectives add test.buff.flat.divergence dummy
scoreboard objectives add test.status.gear.divergence dummy
scoreboard objectives add test.buff.m.mp_regene dummy
scoreboard objectives add test.buff.flat.mp_regene.hi dummy
scoreboard objectives add test.buff.flat.mp_regene.lo dummy
scoreboard objectives add test.status.gear.mp_regene.hi dummy
scoreboard objectives add test.status.gear.mp_regene.lo dummy
scoreboard objectives add test.buff.m.hp_regene dummy
scoreboard objectives add test.buff.flat.hp_regene.hi dummy
scoreboard objectives add test.buff.flat.hp_regene.lo dummy
scoreboard objectives add test.status.gear.hp_regene.hi dummy
scoreboard objectives add test.status.gear.hp_regene.lo dummy

data modify storage test: asset.big_stat set value {atk:1b,def:1b,hp_max:1b,mp_max:1b,mp_regene:1b,hp_regene:1b}
data modify storage test: asset.big_add set value {atk_add:1b,def_add:1b,hp_max_add:1b,mp_max_add:1b,mp_regene_add:1b,hp_regene_add:1b}

data modify storage test: asset.buff.stats set value ["atk","def","hp_max","crit_rate","crit_damage","effect_damage","magic_efficiency","mp_max","divergence","mp_regene","hp_regene"]
