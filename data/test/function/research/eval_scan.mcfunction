#> test:research/eval_scan
# 名前を出すため、その観測の定義(id/name)で eval_scan_line を呼ぶ
# @input
#   macro {id}
#       観測のid
# @within function test:research/eval_scan_loop

$function test:research/eval_scan_line with storage test: asset.scan.$(id)
