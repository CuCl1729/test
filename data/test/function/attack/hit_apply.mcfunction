#> test:attack/hit_apply
# 攻撃者は一時タグdamage_attackerで参照する。
# test:damage/を適用したあと、剣・魔法で共通のダメージ表示(test:damage/display)を呼ぶ
# @context ダメージを受けた対象(1体、tag=hit)
# @within function test:attack/damage

function test:damage/

function test:damage/display {verb:" の攻撃！ "}

# 武器が「命中時に付与するバフ」を持っていれば付与する
# (ダメージ表示が使う#total_damage等を壊さないよう、必ず表示を出したあとに行う)
function test:attack/hit_buff

# エンチャントの命中時の効果(攻撃の場面の buff_from.ench)
execute if data storage test: buff_from.ench run function test:enchant/hit
