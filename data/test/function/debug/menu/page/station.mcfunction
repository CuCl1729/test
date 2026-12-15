#> test:debug/menu/page/station
# デバッグメニューの「ステーション」の Dialog(目次は test:debug/menu)
# @context メニューを開いたプレイヤー
# @within function test:debug/menu

data modify storage test: debug_work.dlg set value {title:"ステーション",actions:[]}
data modify storage test: debug_work.cmds set value []
data modify storage test: debug_work.station_queue set from storage test: asset.station_ids
function test:debug/menu/station_loop
function test:debug/menu/btn {label:"レシピ一覧",cmd:"function test:debug/recipe_list"}
function test:debug/menu/btn_tip {label:"全レシピの材料",cmd:"function test:debug/recipe_materials",tip:"カスタムクラフター。1回分ずつ"}
function test:debug/menu/btn_tip {label:"古いステーションを移行",cmd:"function test:station/migrate",tip:"統合する前に置いたステーションを直す"}
return run function test:debug/menu/show
