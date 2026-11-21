#> test:talk/generated/cond/c4
# 自動生成: tools/datasheet/generate.ps1。直接編集しない(スプレッドシートを直して再生成する)
# 条件: quest:village=done
# @within
#   function test:npc/**
#   function test:quest/**
#   function test:talk/**

execute unless data storage test: story.quest.village{state:"done"} run return 0
return 1
