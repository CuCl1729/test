#> test:ui/dialog/lines
# storage test: ui_work.lines(テキストコンポーネントの一覧)を改行でつないだ1つのコンポーネントにし、ui_work.joined に置く
# @within
#   function test:howto/ui/page
#   function test:job/ui/list/item
#   function test:job/ui/list/open
#   function test:job/ui/tree/item
#   function test:research/ui/detail
#   function test:research/ui/list_item

data modify storage test: ui_work.joined set value {text:"",extra:[]}
execute unless data storage test: ui_work.lines[0] run return 0
data modify storage test: ui_work.joined.extra append from storage test: ui_work.lines[0]
data remove storage test: ui_work.lines[0]
function test:ui/dialog/lines/loop
