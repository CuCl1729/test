#> test:talk/generated/act/a8
# 自動生成: tools/datasheet/generate.ps1。直接編集しない(スプレッドシートを直して再生成する)
# 処理: story:decided=1; coin:+100
# @within
#   function test:npc/**
#   function test:quest/**
#   function test:talk/**

data modify storage test: story.flag.decided set value 1
function test:money/give_coins {n:100}
