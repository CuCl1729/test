#> test:battle/action/skill_list/dispatch
# 一覧で選んだ1件(storage test: skill_list_pick)を使う。「魔法…」は種類 → 効果の画面(チャット)へ
# 種類の数は選んだ時点で数え直す(一覧を出してから時間が経っているため)
# @context 手番のプレイヤー
# @within
#   function test:battle/ui/active_skill_minecart_resolve
#   function test:battle/ui/active_skill_resolve
execute if data storage test: skill_list_pick{kind:"magic"} run function test:battle/action/skill_category_count
execute if data storage test: skill_list_pick{kind:"magic"} run return run function test:battle/action/skill_magic_only
execute if data storage test: skill_list_pick{kind:"weapon"} run return run function test:battle/action/weapon_skill/cast with storage test: skill_list_pick
execute if data storage test: skill_list_pick{kind:"job"} run return run function test:battle/action/job_skill_cast with storage test: skill_list_pick
