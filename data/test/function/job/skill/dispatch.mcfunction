#> test:job/skill/dispatch
# 対応するハンドラ(test:job/skill/handler/<kind>)へparamsをそのまま渡す
# (ギミック/魔法タイプ/効果と同じ「宣言したidを関数名にして呼ぶ」ディスパッチ)
# @context 発動するプレイヤー
# @input
#   macro {kind}
#       job_work.skill_entryから展開済み
# @within function test:job/skill/use

$function test:job/skill/handler/$(kind) with storage test: job_work.skill_entry.params
