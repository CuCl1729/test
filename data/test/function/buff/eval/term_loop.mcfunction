#> test:buff/eval/term_loop
# 自動生成: tools/bignum/gen-eval.cjs。直接編集しない(生成元を直して再生成する)
# work.termsを先頭から1件ずつ消費する(ledger/fold_loopと同じ消費ループの型)
# @within
#   function test:buff/eval/run
#   function test:buff/eval/term_loop

execute unless data storage test: buff_eval.work.terms[0] run return 0

data modify storage test: buff_eval.work.t set from storage test: buff_eval.work.terms[0]
data remove storage test: buff_eval.work.terms[0]

function test:buff/eval/term_one with storage test: buff_eval.work.t

function test:buff/eval/term_loop
