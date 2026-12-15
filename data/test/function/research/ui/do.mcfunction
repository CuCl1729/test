#> test:research/ui/do
# 「研究する」を押した。研究して(できなければ足りないものを)一覧の上に出す
# @context プレイヤー
# @input
#   macro {id}
#       研究のid
# @within function test:research/ui/detail

$function test:research/try {id:"$(id)"}
return run function test:research/ui/list
