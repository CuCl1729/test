#> test:magic/aoe/cast_body
# 自分を中心とした円状に、組み合わせた効果を適用する(リアルタイム戦闘)
# ダメージ量は詠唱者に乗っている値をprojectile/move.mcfunctionと同じ要領で#damageへ移す
# @context 詠唱者
# @within function test:magic/aoe/cast

# action_hit は武器弾の着弾を跨いで持ち越さない。純粋な魔法ならここで消したままになる
data remove storage test: action_hit

execute unless function test:magic/root/commit run return 0

function test:damage/set/copy {from:"@s",to:"#damage"}

scoreboard players operation #damage test.status.crit_rate = @s test.status.crit_rate
scoreboard players operation #damage test.status.crit_damage = @s test.status.crit_damage

# 武器弾のAoEなら、凍結済みの武器actionをaction_hitへ積んで会心/貫通/武器データを復元する
# (6チャンネルのうち物理だけは詠唱者側で既に確定しているその場の値を使う。他の5属性には触れない)
execute if data storage test: magic.player.data.action{kind:"weapon"} run data modify storage test: action_hit set from storage test: magic.player.data.action
execute if data storage test: magic.player.data.action{kind:"weapon"} run function test:action/weapon/load_hit

execute store result score #aoe_radius test.temporary run data get storage test: magic.player.aoe.radius

function test:magic/effect/load
function test:magic/effect/amounts

# 詠唱者を含むプレイヤーはダメージ側の対象から外れる(apply側でtype=!playerに絞っている)ため、
# 自分を巻き込む心配はない。逆に回復効果は円内の味方として自分にも掛かる
# ダメージ表示(test:damage/display)が詠唱者を引けるよう一時タグを付けておく
tag @s add damage_attacker
function test:buff/from/cast

# 中心は実行位置。ふつうは詠唱者の位置だが、つないだ魔法の次の段(test:magic/chain/start)では
# 前の段の弾や設置物の位置になる
# 明示的にaoe.shape="cone"な場合(旧剣AoEの移行先)だけ扇形(scan/aoe/collect)で拾う。それ以外は既存の円形scan
execute if data storage test: magic.player.aoe{shape:"cone"} store result score #aoe_half_angle test.temporary run data get storage test: magic.player.aoe.half_angle
execute if data storage test: magic.player.aoe{shape:"cone"} store result score #aoe_reach test.temporary run data get storage test: magic.player.aoe.radius
# eye_originは採取点(^方向のサンプリング)だけを目線に上げる。戦闘判定/action_hitの基準位置(anchored feet)は
# action/weapon/useが渡した通りのまま変えない
execute if data storage test: magic.player.aoe{shape:"cone",eye_origin:1b} anchored eyes positioned ^ ^ ^ run function test:scan/aoe/collect
execute if data storage test: magic.player.aoe{shape:"cone"} unless data storage test: magic.player.aoe{eye_origin:1b} run function test:scan/aoe/collect
execute unless data storage test: magic.player.aoe{shape:"cone"} run function test:magic/aoe/scan

# 旧剣AoE(武器コンテキストの明示的cone)はscan側で既に薙ぎ払いのパーティクル/音を出している。
# このmagic.playerは今の詠唱そのものなので、ここで確定させてからapplyへ渡す
scoreboard players set #aoe_weapon_cone test.temporary 0
execute if data storage test: magic.player.aoe{shape:"cone"} if data storage test: magic.player.data.action{kind:"weapon"} run scoreboard players set #aoe_weapon_cone test.temporary 1
function test:magic/aoe/apply

tag @s remove damage_attacker
function test:buff/from/end

# 時間でのつなぎが続くなら、中心に目印を残し、秒数のあとにそこから次の段を始める
data remove storage test: chain_work.peek
data modify storage test: chain_work.peek set from storage test: magic.player.chain[0]
execute if data storage test: chain_work{peek:{link:"on_timer"}} run function test:magic/timer/spawn {tag:"timer_fixed"}
