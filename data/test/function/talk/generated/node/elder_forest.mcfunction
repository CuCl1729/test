#> test:talk/generated/node/elder_forest
# 自動生成: tools/datasheet/generate.ps1。直接編集しない(スプレッドシートを直して再生成する)
# 会話のノード「elder_forest」(スプレッドシートの「会話」タブ)。実行位置 = NPC
# @context 話しかけた人
# @within
#   function test:npc/**
#   function test:quest/**
#   function test:talk/**

execute unless function test:talk/party_ready run return run function test:talk/not_ready
function test:talk/begin {node:"elder_forest"}
function test:talk/skip_stop
execute unless entity @s[tag=talk_skipping] run tellraw @a[distance=..16] ""
execute unless entity @s[tag=talk_skipping] run tellraw @a[distance=..16] [{text:"[村長] ",color:"yellow"},{text:"森を守るのじゃな。皆に伝えよう。",color:"white"}]
function test:talk/generated/act/a3
function test:talk/finish
