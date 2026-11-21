#> test:talk/generated/node/herb_accept
# 自動生成: tools/datasheet/generate.ps1。直接編集しない(スプレッドシートを直して再生成する)
# 会話のノード「herb_accept」(スプレッドシートの「会話」タブ)。実行位置 = NPC
# @context 話しかけた人
# @within
#   function test:npc/**
#   function test:quest/**
#   function test:talk/**

function test:talk/begin {node:"herb_accept"}
function test:talk/skip_stop
execute unless entity @s[tag=talk_skipping] run tellraw @s ""
execute unless entity @s[tag=talk_skipping] run tellraw @s [{text:"[薬師] ",color:"yellow"},{text:"ありがとう。ゴブリンを倒してから、薬草を3つ持ってきて。",color:"white"}]
function test:talk/generated/act/a5
function test:talk/finish
