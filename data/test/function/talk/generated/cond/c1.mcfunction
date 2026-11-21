#> test:talk/generated/cond/c1
# 自動生成: tools/datasheet/generate.ps1。直接編集しない(スプレッドシートを直して再生成する)
# 条件: quest:patrol=none
# @within
#   function test:npc/**
#   function test:quest/**
#   function test:talk/**

execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.quest.patrol{state:"active"} run return 0
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.quest.patrol{state:"done"} run return 0
return 1
