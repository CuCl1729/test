#> test:talk/generated/node/elder_village
# 自動生成: tools/datasheet/generate.ps1。直接編集しない(スプレッドシートを直して再生成する)
# 会話のノード「elder_village」(スプレッドシートの「会話」タブ)。実行位置 = NPC
# @context 話しかけた人
# @within
#   function test:npc/**
#   function test:quest/**
#   function test:talk/**

function test:talk/begin {node:"elder_village"}
data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.talk.next set value "elder_village2"
execute unless entity @s[tag=talk_skipping] run tellraw @s ""
execute unless entity @s[tag=talk_skipping] run tellraw @s [{text:"[村長] ",color:"yellow"},{text:"この村は小さいが、皆で支え合っておる。",color:"white"}]
function test:talk/btn {i:1,label:"次へ",node:"elder_village2"}
function test:talk/finish
