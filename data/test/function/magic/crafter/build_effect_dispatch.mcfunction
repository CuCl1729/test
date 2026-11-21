#> test:magic/crafter/build_effect_dispatch
# @input
#   macro {id, folder}
#       処理する要素idとアセット関数の置き場所(test:asset/magic/<folder>/<id>)
# @within function test:magic/crafter/build_effect_entry

$function test:asset/magic/run {id:"$(id)",folder:"$(folder)"}
