#> test:battle/ui/active_skill_page
# チャットの一覧の [前へ] / [次へ](#target_index = 1000 + 行き先のページ)
# @context 手番のプレイヤー
# @within function test:battle/ui/active_skill_resolve
scoreboard players remove #target_index test.temporary 1000
execute store result storage test: skill_list_pick_at.page int 1 run scoreboard players get #target_index test.temporary
function test:battle/action/skill_list/chat with storage test: skill_list_pick_at
