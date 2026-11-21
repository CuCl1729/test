#> test:talk/generated/cond/c2
# 自動生成: tools/datasheet/generate.ps1。直接編集しない(スプレッドシートを直して再生成する)
# 条件: quest:village=none
# @within
#   function test:npc/**
#   function test:quest/**
#   function test:talk/**

execute if data storage test: story.quest.village{state:"active"} run return 0
execute if data storage test: story.quest.village{state:"done"} run return 0
return 1
