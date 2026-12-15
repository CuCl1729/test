#> test:init/asset/item/version
# アイテムの版。説明文の作り方やアイテムのデータの形を変えて配るときは、ここを1つ上げ、
# 同じ番号の test:item/ver/migrate/v<番号> を作る(中身が要らなくても空のファイルを置く)。
# 古い版のアイテムは、持ち物が変わったときとログイン・/reload のときに test:item/refresh/run が今の版にする。
# 番号は tools/datasheet/generate.ps1 も読み、機械の部品のルートテーブルに書く(上げたら生成し直す)
# @within function test:init/asset/

scoreboard players set #item_ver test.constant 2
