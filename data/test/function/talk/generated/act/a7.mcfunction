#> test:talk/generated/act/a7
# 自動生成: tools/datasheet/generate.ps1。直接編集しない(スプレッドシートを直して再生成する)
# 処理: coin:+20; flag:patrolled=1
# @within
#   function test:npc/**
#   function test:quest/**
#   function test:talk/**

function test:money/give_coins {n:20}
data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.flag.patrolled set value 1
