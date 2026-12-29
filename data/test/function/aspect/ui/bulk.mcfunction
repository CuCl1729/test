#> test:aspect/ui/bulk
# 見つけた相をまとめて混ぜる Dialog。1・5・10・作れるだけ(クリエイティブの人は64)のうち、作れる数のボタンを出す
# @context プレイヤー
# @input
#   macro {id}
#       混ぜてできる相
# @within
#   function test:aspect/ui/bulk/do
#   function test:aspect/ui/found/one

execute unless function test:magic/table/near run return fail
function #oh_my_dat:please
$execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.aspect.known.$(id) run return run function test:aspect/ui/found
function test:ui/dialog/begin {title:""}
$data modify storage test: aspect_work.v set from storage test: asset.aspects[{id:"$(id)"}]
data modify storage test: ui_work.dlg.title set from storage test: aspect_work.v.label
data modify storage test: ui_work.dlg.body set value []
function test:aspect/ui/recipe
data modify storage test: ui_work.dlg.body append value {type:"minecraft:plain_message",contents:""}
data modify storage test: ui_work.dlg.body[-1].contents set from storage test: aspect_work.r
# 知らせは混ぜ方の行に置き換える(行が増えるとボタンの位置がずれる)
execute if data storage test: ui_work.notice run data modify storage test: ui_work.dlg.body[-1].contents set from storage test: ui_work.notice
data remove storage test: ui_work.notice
function test:aspect/ui/amounts
data modify storage test: ui_work.dlg.body append value {type:"minecraft:plain_message",contents:{text:"",extra:[]}}
data modify storage test: ui_work.dlg.body[-1].contents.extra set from storage test: aspect_work.amounts

function test:aspect/ui/bulk/max with storage test: aspect_work.ra
data modify storage test: aspect_work.k set value {n:1}
$data modify storage test: aspect_work.k.id set value "$(id)"
execute if score #asp_max test.temporary matches 1.. run function test:aspect/ui/bulk/btn with storage test: aspect_work.k
data modify storage test: aspect_work.k.n set value 5
execute if score #asp_max test.temporary matches 5.. run function test:aspect/ui/bulk/btn with storage test: aspect_work.k
data modify storage test: aspect_work.k.n set value 10
execute if score #asp_max test.temporary matches 10.. run function test:aspect/ui/bulk/btn with storage test: aspect_work.k
execute store result storage test: aspect_work.k.n int 1 run scoreboard players get #asp_max test.temporary
execute if score #asp_max test.temporary matches 2.. unless score #asp_max test.temporary matches 5 unless score #asp_max test.temporary matches 10 run function test:aspect/ui/bulk/btn with storage test: aspect_work.k
data modify storage test: ui_work.dlg.back set value {label:"戻る",cmd:"function test:aspect/ui/found"}
return run function test:ui/dialog/show
