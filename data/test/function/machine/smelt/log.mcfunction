#> test:machine/smelt/log
# @input
#   macro {kind, rare, stage, roll, total, material, count}
#       主産物の抽選結果
# @within function test:machine/smelt/hit

$function test:debug/log {msg:"refine_main $(kind) レア度$(rare) 段階$(stage): $(roll) / $(total) → $(material) x$(count)"}
