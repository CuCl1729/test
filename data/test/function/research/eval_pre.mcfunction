#> test:research/eval_pre
# 名前を出すため、その研究の定義(id/name)で eval_pre_line を呼ぶ
# @input
#   macro {id}
#       前提の研究のid
# @within function test:research/eval_pre_loop

$function test:research/eval_pre_line with storage test: asset.research.$(id)
