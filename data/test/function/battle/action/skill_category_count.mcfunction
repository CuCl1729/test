#> test:battle/action/skill_category_count
# @s = 手番のプレイヤー。習得済み魔法タイプの数(#known_type_count、1種類ならregistry_work.only_type)と有無(#has_magic)を数える。
# スキルの一覧(test:battle/action/skill_list/build)と「魔法…」を選んだとき(skill_list/dispatch)に呼ぶ

function #oh_my_dat:please

scoreboard players set #known_type_count test.temporary 0
data remove storage test: registry_work.only_type
function test:magic/registry/queue_types
function test:battle/action/skill_known_loop

scoreboard players set #has_magic test.temporary 0
execute if score #known_type_count test.temporary matches 1.. run scoreboard players set #has_magic test.temporary 1

