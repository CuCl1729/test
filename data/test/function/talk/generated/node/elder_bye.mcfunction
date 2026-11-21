#> test:talk/generated/node/elder_bye
# 自動生成: tools/datasheet/generate.ps1。直接編集しない(スプレッドシートを直して再生成する)
# 会話のノード「elder_bye」(スプレッドシートの「会話」タブ)。実行位置 = NPC
# @context 話しかけた人
# @within
#   function test:npc/**
#   function test:quest/**
#   function test:talk/**

function test:talk/begin {node:"elder_bye"}
data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.talk.next set value "elder_leave"
execute unless entity @s[tag=talk_skipping] run tellraw @s ""
execute unless entity @s[tag=talk_skipping] run tellraw @s [{text:"[村長] ",color:"yellow"},{text:"また来なされ。",color:"white"}]
function test:talk/btn {i:1,label:"次へ",node:"elder_leave"}
function test:talk/finish
