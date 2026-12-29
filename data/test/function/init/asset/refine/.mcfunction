#> test:init/asset/refine/
# 機械で原石を加工した結果と燃料のレジストリ(スプレッドシートの「精錬の主産物」「精錬の副産物」「前処理の副産物」「燃料」「加工」タブから生成)。
#   asset.refine.<原石> = {main, by}(精錬炉) / asset.pre_by.<前処理の機械>.<原石>(前処理の副産物) / asset.fuel."<アイテムid>" = {count}
#   asset.process.<機械> = 加工の一覧 / asset.process_in.<機械> = 受け付ける材料 / asset.process_fluid.<機械> = 使う液体と作る液体
# @within function test:init/asset/

data modify storage test: asset.refine set value {}
data modify storage test: asset.pre_by set value {}
data modify storage test: asset.fuel set value {}
data modify storage test: asset.process set value {}
data modify storage test: asset.process_in set value {}
data modify storage test: asset.process_fluid set value {}
function test:init/asset/refine/generated/refine
function test:init/asset/refine/generated/processes
function test:init/asset/refine/generated/fuels
