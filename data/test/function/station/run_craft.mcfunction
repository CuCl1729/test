#> test:station/run_craft
# @input
#   macro {craft}
#       今のモードの作る関数(test: を省いたパス)
# @within function test:station/press

# 押した人(取ったボタンをカーソルか持ち物に持っている人。test:station/tick の終わりに消える)に tag=station_user を付け、
# 経験値の支払いやメッセージはその人に向ける(最寄りの人ではない)
tag @a remove station_user
execute as @a[distance=..6] if items entity @s player.cursor *[custom_data~{test:{button:1b}}] run tag @s add station_user
execute unless entity @a[tag=station_user] as @a[distance=..6] if items entity @s container.* *[custom_data~{test:{button:1b}}] run tag @s add station_user
execute unless entity @a[tag=station_user] as @a[distance=..6] if items entity @s weapon.offhand *[custom_data~{test:{button:1b}}] run tag @s add station_user
$function test:$(craft)
tag @a remove station_user
