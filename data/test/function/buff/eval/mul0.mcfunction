#> test:buff/eval/mul0
# 自動生成: tools/bignum/gen-eval.cjs。直接編集しない(生成元を直して再生成する)
# a(i+0) += r(i) × d0(percent の0桁目)。意図的に展開して書く
# @within function test:buff/eval/term_mul
scoreboard players operation #be_t test.buff.work = #be_r0 test.buff.work
scoreboard players operation #be_t test.buff.work *= #be_d0 test.buff.work
scoreboard players operation #be_a0 test.buff.work += #be_t test.buff.work
scoreboard players operation #be_t test.buff.work = #be_r1 test.buff.work
scoreboard players operation #be_t test.buff.work *= #be_d0 test.buff.work
scoreboard players operation #be_a1 test.buff.work += #be_t test.buff.work
scoreboard players operation #be_t test.buff.work = #be_r2 test.buff.work
scoreboard players operation #be_t test.buff.work *= #be_d0 test.buff.work
scoreboard players operation #be_a2 test.buff.work += #be_t test.buff.work
scoreboard players operation #be_t test.buff.work = #be_r3 test.buff.work
scoreboard players operation #be_t test.buff.work *= #be_d0 test.buff.work
scoreboard players operation #be_a3 test.buff.work += #be_t test.buff.work
scoreboard players operation #be_t test.buff.work = #be_r4 test.buff.work
scoreboard players operation #be_t test.buff.work *= #be_d0 test.buff.work
scoreboard players operation #be_a4 test.buff.work += #be_t test.buff.work
scoreboard players operation #be_t test.buff.work = #be_r5 test.buff.work
scoreboard players operation #be_t test.buff.work *= #be_d0 test.buff.work
scoreboard players operation #be_a5 test.buff.work += #be_t test.buff.work
scoreboard players operation #be_t test.buff.work = #be_r6 test.buff.work
scoreboard players operation #be_t test.buff.work *= #be_d0 test.buff.work
scoreboard players operation #be_a6 test.buff.work += #be_t test.buff.work
