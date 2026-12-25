#> test:battle/reward/field_kill
# 32ブロック以内のプレイヤー全員に報酬(経験値・ドロップ・装備のドロップ・職業の経験値)を渡す(test:battle/reward/grant)。
# ダメージの途中では渡さない(個別ストレージの参照先が切り替わるなど、ダメージ処理の作業用データを壊さないため)
# @context ターン制の戦闘の外で倒された敵(test:tickから、このtickの終わりに消される直前に、at @s)
# @within function test:tick

tag @a[distance=..32] add battle_reward_recipient
function test:battle/reward/grant
tag @a remove battle_reward_recipient
