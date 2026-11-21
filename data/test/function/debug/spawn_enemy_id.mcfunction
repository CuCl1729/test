#> test:debug/spawn_enemy_id
# @s (プレイヤー) のすぐ横、今いる次元に召喚する。
# 殴るとバトルになるのとフィールドのAIは test:turn でのみ動く(test:action ではそのままダメージが入る)
# @input
#   macro {id}
#       敵のid(スプレッドシートの「敵」タブ)
# @within function test:debug/menu/enemy_button

$execute positioned ~1 ~ ~ run function test:asset/enemy/spawn {id:"$(id)"}
