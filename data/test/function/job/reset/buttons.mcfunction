#> test:job/reset/buttons
# @context プレイヤー
# @input
#   macro {ok, no}
#       押すと /trigger test.job_reset set <番号×10+1(実行)/+2(キャンセル)> になる値
# @within function test:job/reset/request

$tellraw @s [{text:"[実行]",color:"red",click_event:{action:"run_command",command:"/trigger test.job_reset set $(ok)"}},{text:" "},{text:"[キャンセル]",color:"aqua",click_event:{action:"run_command",command:"/trigger test.job_reset set $(no)"}}]
