#> test:tick
# HPの得点が /scoreboard などで直に書かれた・aliveの得点がまだ無い相手の test.status.alive を、どの処理が読むより先にそろえる
# 大きな数にする前の得点を持つ相手(ログインし直した人・読み込まれた敵)を、どの処理が読むより先に移す
# @within tag/function minecraft:tick
function test:big/migrate/tick
execute as @e[scores={test.status.hp.hi=..2147483647}] unless entity @s[scores={test.status.hp.hi=1..,test.status.alive=1}] unless entity @s[scores={test.status.hp.hi=0,test.status.hp.lo=1..,test.status.alive=1}] unless entity @s[scores={test.status.hp.hi=0,test.status.hp.lo=0,test.status.alive=0}] run function test:status/hp/sync



execute if data storage test: field_cleanup[0] as @a[scores={test.leave_game=1..}] run function test:magic/field/rejoin
# ワールドが即停止し1tickも進まずに再ログインした場合、持ち主について回る物の片付けが一度も走らないまま残ってしまうのを防ぐ
execute as @a[scores={test.leave_game=1..}] at @s run function test:magic/owner/rejoin

execute as @e[type=mannequin,tag=magic_dash_proxy] at @s run function test:magic/dash/tick

execute as @e[tag=projectile] at @s run function test:projectile/move
execute as @a run function test:cache/slot_check
# 初めて入った人と、相ができる前から遊んでいる人に、相を用意する(1人1回)
execute as @a unless score @s test.aspect.ready matches 1 run function test:aspect/start
execute as @a run function test:job/skill/bundle_check_inventory
execute as @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{test:{skill_marker:1b}}}}}] run function test:job/skill/bundle_check_dropped
execute as @e[type=player] run function test:ui/bar/
# ステーション(工房・強化台・魔法台・Jobステーション)。種類ごとの違いは init/asset/station のレジストリにある
execute as @e[tag=station] at @s if entity @e[type=player,distance=..6] run function test:station/tick
# 期限切れの作業台ボタンを回収する。すべての台が入力を処理した後に行う。
execute as @a if items entity @s player.cursor *[custom_data~{test:{station_action:{}}}] run item replace entity @s player.cursor with air
clear @a *[custom_data~{test:{station_action:{}}}]
clear @a *[custom_data~{test:{button:1b}}]
kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{test:{station_action:{}}}}}}]
# ログインし直したプレイヤー(職業のボーナスを組み直す。戦闘中にログアウトしていたら、戦闘の続きに戻すか元の場所へ帰す)
execute as @a[scores={test.leave_game=1..}] run function test:job/refresh_bonus
execute as @a[scores={test.leave_game=1..}] run function test:job/advancement/sync
execute as @a[scores={test.leave_game=1..}] run function test:item/refresh/run {ender:1}
execute as @a[scores={test.leave_game=1..}] at @s run function test:battle/rejoin
execute in test:arena as @e[tag=battle_marker] at @s run function test:battle/tick
# 戦闘の床の端まで歩くと逃げる。落ちたら立ち位置へ戻す
execute as @a[tag=battle_member] at @s if dimension test:arena run function test:battle/edge/check
# 戦闘中の入り口(フィールドに残る。叩くと途中参加できる)を見えるようにする
execute in test:turn as @e[tag=battle_entrance,distance=0..] at @s run particle minecraft:portal ~ ~1 ~ 0.3 0.6 0.3 0 2
execute as @e[tag=skill_minecart,tag=!skill_effect_minecart,tag=!target_minecart,tag=!active_skill_minecart] at @s run function test:battle/ui/cart/tick_skill_type
execute as @e[tag=active_skill_minecart] at @s run function test:battle/ui/cart/tick_active_skill
execute as @e[tag=skill_effect_minecart] at @s run function test:battle/ui/cart/tick_skill_effect
execute as @e[tag=target_minecart] at @s run function test:battle/ui/cart/tick_target
execute as @e[tag=item_minecart] at @s run function test:battle/ui/cart/tick_item
execute as @e[tag=enemy] at @s run function test:status/hp_display/tick
# ボス(シートの「ボス」)のボスバー
execute as @e[tag=boss] at @s run function test:boss/bar
# 逃げた人を、戻った先の周りが読み込まれてから敵から離し、猶予が切れるまで見守る
execute as @a[tag=flee_safe] at @s run function test:battle/action/flee/wait
execute in test:turn as @e[tag=enemy,tag=!battle_member,distance=0..,scores={test.status.alive=1}] at @s if data entity @s data.ai_field_enabled run function test:battle/field_ai/tick
# test:action の敵(シートの「アクションAI」)は追ってきて、予兆のあとに攻撃する
execute in test:action as @e[tag=enemy,tag=!battle_member,distance=0..,scores={test.status.alive=1}] if data entity @s data.ai_action at @s run function test:action_ai/tick

# 防具の自動発動の魔法(イベントの最中には唱えず、test:equip/proc/queueがタグで予約したものをここで唱える)
execute as @a[scores={test.equip.has_watch=1}] at @s run function test:equip/proc/watch/check
# ターン制の戦闘中の予約は、手番の終わり(test:battle/turn/proc_all)で実行する
execute as @a[tag=equip_proc_queued] at @s unless score @s test.battle.id matches 1.. run function test:equip/proc/run

# 召喚と同じtick内でtextを設定するとクライアントに反映されないことがあるため、次のtickで確定させる
# (毎ticktpして浮き上がらせる案は、tpのたびにtextの描画が崩れることが判明したため不採用。静止表示のみ)
execute as @e[tag=damage_pop_text_pending] run function test:damage/pop/text
tag @e[tag=damage_pop_text_pending] remove damage_pop_text_pending

execute as @e[tag=damage_pop] run scoreboard players remove @s test.damage_pop.life 1
execute as @e[tag=damage_pop,scores={test.damage_pop.life=..0}] run tag @s add kill

function test:debug/tick
# 全滅(同じディメンションに起きている人がいない)は、誰かを戻す前に全員ぶん決めておく(戻った人を味方に数えないため)
execute as @a[tag=downed] at @s unless entity @a[tag=!downed,gamemode=!spectator,distance=0..] run tag @s add downed_wipe
execute as @a[tag=downed] at @s run function test:status/downed/tick with storage test: asset.config

# 工場(test:factory): 区画ができるのを待っている人を移す(forceload した直後はチャンクがまだ読み込まれていないため)
execute as @a[tag=factory_going] run function test:factory/go_try
# 工場の中だけサバイバル、それ以外はアドベンチャー(クリエイティブ・スペクテイターの人はそのまま)。
# 毎tick見るので、鍵で行き来したときのほか、工場で死んで別の場所で復活したときやログインし直したときも切り替わる
execute as @a[gamemode=adventure] at @s if dimension test:factory run gamemode survival @s
execute as @a[gamemode=survival] at @s unless dimension test:factory run gamemode adventure @s

scoreboard players add @e[tag=time] test.time 1
# 設置の魔法で置いた物(起動の条件・残る時間・持ち主)
execute as @e[type=armor_stand,tag=magic_device] at @s run function test:magic/place/tick
# 一定間隔で次の段を起こす、持ち主に付いて回る発生源。
# 場より先に動かすこと: 回数を使い切った発生源は kill タグを付けるので、
# それに乗っている場が「元が消えた」と気付いて降りられるようにするため(降りないと道連れになる)
execute as @e[type=armor_stand,tag=magic_emitter] at @s run function test:magic/periodic/self_tick
# 自己・一瞬の範囲の後ろの「時間で」を待つ目印(場より先: 消えるときに乗っている場が降りられるように)
execute as @e[type=armor_stand,tag=magic_timer] at @s run function test:magic/timer/tick
# 発動ルートが失効した・持ち主の状態が変わった持続中ビームを、実体の無いもの含めて片付ける
function test:magic/beam/root/watch
# 継続の魔法。プレイヤーが押し続けているビームは実体を持たず、毎 tick 視線から線を引く
execute as @a[scores={test.magic.beam=1}] at @s run function test:magic/beam/tick
# 設置物・弾・自分から自動で出たビーム(有限の時間。向きは持ち主のカメラによらない)
execute as @e[type=armor_stand,tag=magic_beam] at @s run function test:magic/beam/auto_tick
# 継続する場(出した元について動く。出入りは毎 tick 見てバフを付け外しする)
execute as @e[type=armor_stand,tag=magic_field] at @s run function test:magic/field/tick
# 自己持続(毎パルスの回復)
execute as @e[type=armor_stand,tag=magic_sustain] at @s run function test:magic/cont/self_tick

# 全体共通の1秒クロック。バフ/デバフの継続時間は「秒」で持っているためここで進める
scoreboard players add #clock test.time 1
execute if score #clock test.time matches 20.. run scoreboard players set #clock test.time 0
execute if score #clock test.time matches 0 run function test:buff/tick_second_all
# 聖騎士の加護(シールドに応じた会心ダメージ・神秘)
execute if score #clock test.time matches 0 as @a at @s run function test:shield/aura with storage test: asset.config
execute if score #clock test.time matches 0 run function test:init/axis
execute if score #clock test.time matches 0 run function test:boss/bar_gc
# 鉱山のリセット(誰もいない鉱山に最初の1人が入ったら元に戻す)
execute if score #clock test.time matches 0 run function test:mine/tick_second
# 採取ポイント(5秒ごとに置き直し、毎秒復活を見る)
execute if score #clock test.time matches 0 run function test:gather/tick_second
# 終わった戦闘の入り口を消してから湧き場所と祭壇を見る(同じ場所に古い入り口が残っていると、祭壇の戦闘がその番号を拾う)
execute if score #clock test.time matches 0 in test:turn as @e[tag=battle_entrance,distance=0..] run function test:battle/close/entrance_gc
execute if score #clock test.time matches 0 run function test:spawn/tick_second
# 機械(原石を加工するマルチブロック)。読み込まれているものだけ。ターン制のアリーナでは動かさない
execute if score #clock test.time matches 0 as @e[type=armor_stand,tag=machine,tag=!summoned,tag=!kill] at @s unless dimension test:arena run function test:machine/tick_second
# 魔法作物(工場の区画にあるものだけ。下の耕地を確かめ、時間が来たら育てる)
execute if score #clock test.time matches 0 in test:factory as @e[type=interaction,tag=magic_crop,distance=0..] at @s run function test:farm/tick

# NPC(5秒ごとに置き直す。近くのプレイヤーの方を向き、いなくなったら元の向きに戻る)
execute if score #clock test.time matches 0 run function test:npc/tick_second
execute as @e[type=!interaction,tag=npc_body] at @s if entity @a[distance=..6] run function test:npc/look_at
execute as @e[type=!interaction,tag=npc_body,tag=npc_looking] at @s unless entity @a[distance=..6] run function test:npc/look_home

# 会話: 選択肢のボタン(/trigger test.talk)を押した人。毎秒、NPC から離れた人の会話を終える
execute as @a[scores={test.talk=1..}] at @s run function test:talk/press
execute if score #clock test.time matches 0 as @a[tag=talking] at @s run function test:talk/range

# デバッグメニューのボタン(/trigger test.ui.dialog.debug)を押した人。押せるのはメニューを開いたことのある人だけ
execute as @a[tag=debug_user] unless score @s test.ui.dialog.debug matches 0 at @s run function test:debug/menu/press

# プレイヤー用の Dialog(メニュー・研究・ジョブ)のボタン(/trigger test.ui.dialog)。メニューは G キー(クイックアクション)とポーズ画面から開くので、毎秒だれでも押せるようにする
execute if score #clock test.time matches 0 run scoreboard players enable @a test.ui.dialog
# 満腹度は表示しないので、いつも満腹にしておく(バニラのダメージは test:init のゲームルールで切ってある)
execute if score #clock test.time matches 0 as @a unless entity @s[nbt={active_effects:[{id:"minecraft:saturation"}]}] run effect give @s minecraft:saturation infinite 0 true
execute as @a[scores={test.ui.dialog=1..}] at @s run function test:ui/dialog/press

# クエスト: 毎秒、場所に行く段階を見て、一覧の trigger を使えるようにする。一覧を押した人に出す
execute if score #clock test.time matches 0 run function test:quest/generated/reach
execute if score #clock test.time matches 0 run scoreboard players enable @a test.quest
execute as @a[scores={test.quest=1..}] run function test:quest/list

# プレイヤーの番号(店・銀行のトロッコの持ち主に使う)
execute as @a unless score @s test.pid matches 1.. run function test:init/assign_pid
# 店・銀行のトロッコ: 店員・銀行員の近くの人の目線を見て出す・動かす・片付ける。UIのアイテムを取った人の処理。持ち主のいないトロッコの片付け
execute as @a[gamemode=!spectator] at @s if entity @e[type=interaction,tag=npc_counter,distance=..6] run function test:npc/cart/player
execute as @a if items entity @s player.cursor *[minecraft:custom_data~{test:{shop_ui:{}}}] at @s run function test:npc/cart/click {from:"cursor"}
execute as @a if items entity @s container.* *[minecraft:custom_data~{test:{shop_ui:{}}}] at @s run function test:npc/cart/click {from:"inv"}
execute as @e[type=chest_minecart,tag=npc_cart] at @s run function test:npc/cart/cart_tick

execute as @e[tag=executer] at @s rotated as @n[tag=Temp] run teleport @s ~ ~ ~ ~ ~

tag @e[tag=executer] remove executer

# ターン制の戦闘の外(test:action・フィールドの先制攻撃など)で倒した敵の報酬を、近くのプレイヤーに渡す
# (戦闘中の敵は手番の終わりに test:battle/turn/proc_all が渡す。ダミーは報酬を持たない)
execute as @e[tag=kill,tag=enemy,tag=!battle_member,tag=!battle_killed,tag=!dummy] at @s run function test:battle/reward/field_kill
# 手番の外で倒れた戦闘中の敵(バフの効果切れなど)は、消える前にその戦闘の参加者へ渡す
execute as @e[tag=kill,tag=battle_reward_pending] at @s run function test:battle/reward/flush

# 死亡するエンティティに騎乗しているtext_display(HP表示等)は道連れにしないと取り残されるため、
# 同じタイミングでkillタグを付けてまとめて消す
execute as @e[tag=kill] on passengers run tag @s add kill

execute as @e[tag=kill,tag=magic_root_member] run function test:magic/root/release

scoreboard players reset @e[tag=kill]
kill @e[tag=kill]
# バニラのモブは倒れる演出のあいだ(約1秒)残るので、タグを全部外して、どの処理にも拾われないようにする
execute as @e[tag=kill] run data modify entity @s Tags set value []
