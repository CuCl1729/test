#> test:talk/generated/cond/c3
# 自動生成: tools/datasheet/generate.ps1。直接編集しない(スプレッドシートを直して再生成する)
# 条件: story:path>=1
# @within
#   function test:npc/**
#   function test:quest/**
#   function test:talk/**

scoreboard players set #cv test.temporary 0
execute store result score #cv test.temporary run data get storage test: story.flag.path
execute unless score #cv test.temporary matches 1.. run return 0
return 1
