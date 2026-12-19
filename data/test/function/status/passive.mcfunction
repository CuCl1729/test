#> test:status/passive
# バフより前に入る「受け身の取り分」P を
# #passive_p test.buff.work に入れる。
#   プレイヤー: test.status.gear.<名前>(装備ぶんのキャッシュ。test:status/gear が作り直す) +
#               test.job_bonus.<名前> + test.level_bonus.<名前>
#   それ以外:   test.status.base.<名前>(召喚時に控えた値。asset/enemy/summon 参照)
# 大きな数のステータス(asset.big_stat)は test:status/passive_big が #passive_p test.big.hi / lo に入れる。
# 合計が32bitに収まったら 1、収まらなかったら 0 を返す(0のときの #passive_p は使わない)。
# 公開用の実効値は test:status/compose、参照値は test:buff/actor/reference がこれを土台に作る
# @context 対象
# @input
#   macro {status}
#       ステータス名
# @within
#   function test:buff/actor/stat_one
#   function test:consumable/heal
#   function test:status/compose

$execute if data storage test: asset.big_stat.$(status) run return run function test:status/passive_big {status:"$(status)"}

scoreboard players set #passive_p test.buff.work 0
$execute unless entity @s[type=player] run scoreboard players operation #passive_p test.buff.work = @s test.status.base.$(status)
execute unless entity @s[type=player] run return 1

# 素の受け身(装備+職業+レベル)を求め、stat_scale の変換ルールがあればバフ・他変換前の値から1段だけ加算する
$execute store result score #passive_ok test.buff.work run function test:status/passive_base {status:"$(status)"}
execute if score #passive_ok test.buff.work matches 0 run return 0
# 聖騎士の加護の上がり分(test:shield/aura)。P_base には入らないので、stat_scale の元にはならない
$execute if data storage test: asset.aura_stat.$(status) run scoreboard players operation #passive_p test.buff.work += @s test.aura.$(status)
$execute if entity @s[tag=job_stat_scale] run return run function test:status/scale/apply_int {to:"$(status)"}
return 1
