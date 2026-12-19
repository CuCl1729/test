#> test:research/scan/bar
# #scan_t(0〜18 tick)を5マスの進み具合にしてアクションバーに出す
# @context プレイヤー
# @within function test:research/scan/progress

execute if score #scan_t test.temporary matches 0..3 run function test:ui/bar/say {msg:[{text:"調べ中… ",color:"gray"},{text:"□□□□□",color:"dark_gray"}]}
execute if score #scan_t test.temporary matches 4..7 run function test:ui/bar/say {msg:[{text:"調べ中… ",color:"gray"},{text:"■",color:"aqua"},{text:"□□□□",color:"dark_gray"}]}
execute if score #scan_t test.temporary matches 8..11 run function test:ui/bar/say {msg:[{text:"調べ中… ",color:"gray"},{text:"■■",color:"aqua"},{text:"□□□",color:"dark_gray"}]}
execute if score #scan_t test.temporary matches 12..15 run function test:ui/bar/say {msg:[{text:"調べ中… ",color:"gray"},{text:"■■■",color:"aqua"},{text:"□□",color:"dark_gray"}]}
execute if score #scan_t test.temporary matches 16.. run function test:ui/bar/say {msg:[{text:"調べ中… ",color:"gray"},{text:"■■■■",color:"aqua"},{text:"□",color:"dark_gray"}]}
