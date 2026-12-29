#> test:debug/menu/altar_button
# @context メニューを開いたプレイヤー
# @input
#   macro {id}
#       祭壇のid
# @within function test:debug/menu/altar_loop
$function test:debug/menu/btn/tip {label:"祭壇 $(id) エッグ",cmd:"function test:altar/give {id:\"$(id)\"}",tip:"両マップに置く。捧げ物で敵を呼ぶ"}
