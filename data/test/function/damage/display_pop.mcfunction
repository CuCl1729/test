#> test:damage/display_pop
# 頭上に短命のtext_displayを生成し、ダメージ量を一定時間だけポップアップ表示する
# (共有の合計は次のtickには変わっているので、生成したtext_display自身の専用スコアへ合計(大きな数)をコピーしておく)
# @context ダメージを受けた対象
# @within function test:damage/display

# textは召喚と同じtick内で設定するとクライアントに反映されないことがあるため、値だけここで確定させ、
# 実際のtext設定は次のtick(test:tick → test:damage/pop_text)でdamage_pop_text_pendingタグを見て行う。
# 毎tick少しずつtpして浮き上がらせる案は、tpのたびにtextの描画が崩れる(検証済み)ため採用しない。
# 敵本体・HPバー(頭上1.5ブロック)と被らないよう、少し高い位置から静止した状態で出す
execute at @s run summon text_display ~ ~2.5 ~ {Tags:[damage_pop,damage_pop_new,damage_pop_text_pending],billboard:"center",text:{text:""}}

scoreboard players operation @n[tag=damage_pop_new,distance=..3] test.damage_pop.hi = #total_damage test.big.hi
scoreboard players operation @n[tag=damage_pop_new,distance=..3] test.damage_pop.lo = #total_damage test.big.lo
scoreboard players set @n[tag=damage_pop_new,distance=..3] test.damage_pop.life 20

tag @n[tag=damage_pop_new,distance=..3] remove damage_pop_new
