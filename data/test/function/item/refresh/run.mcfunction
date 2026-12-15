#> test:item/refresh/run
# 持ち物(とエンダーチェスト)の古い版のアイテムを今の版にして同じ欄に戻し、直した数を知らせる。
# 説明文の作り直しが @n[tag=text](オーバーワールドの 0 0 0)を使うので、オーバーワールドで動かす
# @context プレイヤー
# @input
#   macro {ender}
#       1 ならエンダーチェストも調べる(ログイン・/reload・デバッグ)。持ち物が変わったときは 0
# @within
#   function test:cache/update
#   function test:debug/item_refresh
#   function test:load
#   function test:tick

$execute in minecraft:overworld positioned 0.0 0.0 0.0 run function test:item/refresh/scan {ender:$(ender)}
