#> test:station/decorate_by_id
# レジストリの name/color/icon で飾りを付ける
# (GUIの題名はこの後 test:station/enter_mode がモード名付きに直す)
# @context ステーションのマーカー
# @input
#   macro {id}
#       ステーションの種類
# @within
#   function test:station/place
#   function test:station/tick

$function test:station/decorate with storage test: asset.station.$(id)
