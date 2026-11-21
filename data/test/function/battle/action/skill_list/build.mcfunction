#> test:battle/action/skill_list/build
# ターン制の「スキル」の一覧を data.turn.active_skill_slot に作る(チャットとトロッコで共通)。
# 並びは「魔法…」(覚えた魔法の種類があれば。押すと種類 → 効果の画面へ)、武器の右クリックの技(test:battle/action/weapon_skill/list)、
# 職業スキル(skill_order の新しい順。戦闘で使えるものだけ)。1件は {kind:"magic"|"weapon"|"job", label, i? / job?, node?}。
# 件数を #skill_list_n に入れる
# @context 手番のプレイヤー
# @within
#   function test:battle/action/skill
#   function test:battle/ui/skill_hover_summon
function test:battle/action/skill_category_count
data modify storage test: skill_list set value {out:[]}
execute if score #has_magic test.temporary matches 1 run data modify storage test: skill_list.out append value {kind:"magic",label:"魔法…"}
function test:battle/action/weapon_skill/list
data modify storage test: skill_list.wa set from entity @n[tag=battle_marker,distance=..64] data.turn.wa
scoreboard players set #sl_i test.temporary 0
function test:battle/action/skill_list/add_weapons
function #oh_my_dat:please
data modify storage test: skill_list.jobs set from storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.skill_order
function test:battle/action/skill_list/add_jobs
data modify entity @n[tag=battle_marker,distance=..64] data.turn.active_skill_slot set from storage test: skill_list.out
execute store result score #skill_list_n test.temporary run data get storage test: skill_list.out
data remove storage test: skill_list
