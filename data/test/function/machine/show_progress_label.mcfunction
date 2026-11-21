#> test:machine/show_progress_label
# @context 処理中の機械のマーカー
# @input
#   macro {p}
#       進み(%)
# @within function test:machine/show_progress

$function test:machine/status {label:"処理中 $(p)%",color:"green"}
