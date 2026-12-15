#> test:research/knowledge_lore
# 研究の一覧に出す知識の量を research_work.klore(属性ごとの「火 12」。1行に並べる)に、スキルポイントを research_work.ksp に作る
# @context プレイヤー(oh_my_dat は @s を指している)
# @within function test:research/ui/list

data modify storage test: research_work.klore set value []
data modify storage test: research_work.kt set from storage test: asset.knowledge_types
function test:research/knowledge_lore_loop
data modify storage test: research_work.kl set value {sp:0}
execute store result storage test: research_work.kl.sp int 1 run scoreboard players get @s test.status.skill_point
function test:research/knowledge_lore_sp with storage test: research_work.kl
