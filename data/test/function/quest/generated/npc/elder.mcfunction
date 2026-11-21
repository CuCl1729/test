#> test:quest/generated/npc/elder
# 自動生成: tools/datasheet/generate.ps1。直接編集しない(スプレッドシートを直して再生成する)
# NPC「elder」に話しかけたときに進む段階(会話の前)
# @context 話しかけた人
# @within function test:npc/**

function test:quest/talk_hit {id:"patrol",stage:2,need:1,main:0b}
function test:quest/talk_hit {id:"village",stage:1,need:1,main:1b}
