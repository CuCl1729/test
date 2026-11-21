#> test:battle/ui/active_skill_page
# @s = 手番のプレイヤー。チャットの一覧の [前へ] / [次へ](#target_index = 1000 + 行き先のページ)
scoreboard players remove #target_index test.temporary 1000
execute store result storage test: skill_list_pick_at.page int 1 run scoreboard players get #target_index test.temporary
function test:battle/action/skill_list/chat with storage test: skill_list_pick_at
