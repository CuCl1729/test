#> test:station/mode_gone
# 魔法台は画面が Dialog(test:magic/table/)に移ったので、樽の画面のモード(研究・作成)のままの魔法台を、今のモードに入り直させる
# (研究のモードのままのものも、切り替えのボタンも、樽の中のUIも消える)
# @context ステーションのマーカー(実行位置は樽)
# @within function test:station/tick

data modify entity @s data.station.mode set value 0
data remove entity @s data.station.keep
data remove entity @s data.station.main
data remove entity @s data.research_ui
tag @s remove station_multi
