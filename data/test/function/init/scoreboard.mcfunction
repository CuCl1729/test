#> test:init/scoreboard
#
# @Within function test:init/
# @input
#   macro {status}
# @within function test:init/

scoreboard objectives add test.X0 dummy
scoreboard objectives add test.impulse.x dummy
scoreboard objectives add test.impulse.y dummy
scoreboard objectives add test.impulse.z dummy
scoreboard objectives add test.magic_uid dummy
scoreboard objectives add test.magic_cast dummy
scoreboard objectives add test.device.life dummy
scoreboard objectives add test.device.timer dummy
scoreboard objectives add test.magic.press dummy
scoreboard objectives add test.magic.press_fresh dummy
scoreboard objectives add test.ai.cd dummy
scoreboard objectives add test.ai.windup dummy
# ターン制で、この手番にあと何回動くか(シートの「行動回数」− 1。test:battle/turn/enemy_again) / 行動パターンの次の手(test:battle/enemy_ai/pattern)
scoreboard objectives add test.ai.actions dummy
scoreboard objectives add test.ai.step dummy
# ボスのボスバーの番号(test:boss/。#boss_next が最後に配った番号)
scoreboard objectives add test.boss.bar dummy
scoreboard objectives add test.give_up trigger
scoreboard objectives add test.spawn.point dummy
scoreboard objectives add test.altar.near dummy
scoreboard objectives add test.enemy.level dummy
# 継続(ビーム・場・自己持続)と追尾
#   test.magic.hold    押し続けを記録した時刻(gametime)。途切れたらプレイヤーのビームが止まる
#   test.magic.beam    プレイヤーのビームが出ている間 1
#   test.magic.mp_frac 維持MPの端数(1秒未満のぶんを持ち越す。小さい値が0に落ちないように)
#   test.magic.eid     追尾の相手・場の中に居る者を覚えるための通し番号
#   test.homing.target 今狙っている相手の test.magic.eid
#   test.periodic.count 一定間隔で次の段を始められる残り回数
scoreboard objectives add test.magic.hold dummy
scoreboard objectives add test.magic.held dummy
scoreboard objectives add test.magic.billed dummy
scoreboard objectives add test.magic.beam dummy
# 発動ルート(magic_roots)のうち、今押し続けているビームが仮想の保持を1つ足している相手のid(無ければ0)
scoreboard objectives add test.magic.beam_root dummy
scoreboard objectives add test.magic.mp_frac dummy
scoreboard objectives add test.magic.eid dummy
# 分裂で生まれた弾が当たらない敵の test.magic.eid(親が当たった敵)
scoreboard objectives add test.magic.skip dummy
scoreboard objectives add test.homing.target dummy
scoreboard objectives add test.homing.launch dummy
scoreboard objectives add test.magic.manual_launch dummy
scoreboard objectives add test.periodic.count dummy
# 場から一定間隔で次の段を出すまでの tick(場は test.device.timer をパルスの間隔に使っているので別に持つ)
scoreboard objectives add test.periodic.timer dummy
# 一定間隔の作成時に持ち主のスコアから間隔を短縮する割合(%)。無ければ0として扱う(test:magic/periodic/interval)
scoreboard objectives add test.periodic.reduce dummy
# 継続の魔法の端数の持ち越し(1秒あたりの値を1パルスぶんに縮めたときの余り)。
# 持続物の本体ごとに持つので、別のビームや別の場の端数を借りることはない
scoreboard objectives add test.magic.frac.fire dummy
scoreboard objectives add test.magic.frac.water dummy
scoreboard objectives add test.magic.frac.wood dummy
scoreboard objectives add test.magic.frac.metal dummy
scoreboard objectives add test.magic.frac.earth dummy
scoreboard objectives add test.magic.frac.physics dummy
scoreboard objectives add test.magic.frac.heal dummy
scoreboard objectives add test.magic.frac.shield dummy
scoreboard objectives add test.Y0 dummy
scoreboard objectives add test.Z0 dummy

scoreboard objectives add test.X1 dummy
scoreboard objectives add test.Y1 dummy
scoreboard objectives add test.Z1 dummy

scoreboard objectives add test.speed dummy
scoreboard objectives add test.constant dummy

function test:init/set_constant

scoreboard objectives add test.temporary dummy
# 大きな数の計算用(test:big/)。値 = hi×10000 + lo
scoreboard objectives add test.big.hi dummy
scoreboard objectives add test.big.lo dummy

# 武器弾の着弾グループ(test:action/weapon/group)の再入深度。同期的な一時状態なので
# リロードをまたいで残らないよう、必ず0に戻す(タグも同様に掃除する)
scoreboard players set #weapon_group_depth test.temporary 0
tag @e remove weapon_hit

scoreboard objectives add test.multi_shot dummy

scoreboard objectives add test.repeat dummy

scoreboard objectives add test.time dummy

scoreboard objectives add test.gravity dummy
scoreboard objectives add test.gravity_time dummy

scoreboard objectives add test.boolean dummy

scoreboard objectives add test.range dummy

scoreboard objectives add test.substatus dummy

scoreboard objectives add test.multiplier dummy
scoreboard objectives add test.calc.base dummy
scoreboard objectives add test.calc.add dummy

scoreboard objectives add test.scale dummy

# 属性ごとのダメージ。大きな数(test:big/)で、値 = hi×10000 + lo
# 大きな数にする前の古い名前を消す(ないときは何もしない)
scoreboard objectives remove test.fire_damage
scoreboard objectives remove test.water_damage
scoreboard objectives remove test.wood_damage
scoreboard objectives remove test.metal_damage
scoreboard objectives remove test.earth_damage
scoreboard objectives remove test.physics_damage
scoreboard objectives remove test.damage_pop.value
scoreboard objectives add test.fire_damage.hi dummy
scoreboard objectives add test.fire_damage.lo dummy
scoreboard objectives add test.water_damage.hi dummy
scoreboard objectives add test.water_damage.lo dummy
scoreboard objectives add test.wood_damage.hi dummy
scoreboard objectives add test.wood_damage.lo dummy
scoreboard objectives add test.metal_damage.hi dummy
scoreboard objectives add test.metal_damage.lo dummy
scoreboard objectives add test.earth_damage.hi dummy
scoreboard objectives add test.earth_damage.lo dummy
scoreboard objectives add test.physics_damage.hi dummy
scoreboard objectives add test.physics_damage.lo dummy

scoreboard objectives add test.fire_damage.bonus dummy
scoreboard objectives add test.water_damage.bonus dummy
scoreboard objectives add test.wood_damage.bonus dummy
scoreboard objectives add test.metal_damage.bonus dummy
scoreboard objectives add test.earth_damage.bonus dummy
scoreboard objectives add test.physics_damage.bonus dummy

scoreboard objectives add test.fire_resist dummy
scoreboard objectives add test.water_resist dummy
scoreboard objectives add test.wood_resist dummy
scoreboard objectives add test.metal_resist dummy
scoreboard objectives add test.earth_resist dummy
scoreboard objectives add test.physics_resist dummy

scoreboard objectives add test.fire_resist.pene dummy
scoreboard objectives add test.water_resist.pene dummy
scoreboard objectives add test.wood_resist.pene dummy
scoreboard objectives add test.metal_resist.pene dummy
scoreboard objectives add test.earth_resist.pene dummy
scoreboard objectives add test.physics_resist.pene dummy

scoreboard objectives add test.fire_resist.debuff dummy
scoreboard objectives add test.water_resist.debuff dummy
scoreboard objectives add test.wood_resist.debuff dummy
scoreboard objectives add test.metal_resist.debuff dummy
scoreboard objectives add test.earth_resist.debuff dummy
scoreboard objectives add test.physics_resist.debuff dummy

scoreboard objectives add test.fire_damage_inc.bonus dummy
scoreboard objectives add test.water_damage_inc.bonus dummy
scoreboard objectives add test.wood_damage_inc.bonus dummy
scoreboard objectives add test.metal_damage_inc.bonus dummy
scoreboard objectives add test.earth_damage_inc.bonus dummy
scoreboard objectives add test.physics_damage_inc.bonus dummy

scoreboard objectives add test.def.pene dummy
scoreboard objectives add test.def.debuff dummy
scoreboard objectives add test.def.coefficient dummy

scoreboard objectives add test.slotnumber dummy

# 範囲タイプと組み合わせた投射体が着弾時に円状へ効果を出すための半径
scoreboard objectives add test.aoe_radius dummy

# 投射体を撃った詠唱者のOhMyDatID。着弾は詠唱の数tick後になるため、
# ダメージ表示で詠唱者を引けるようにここへ控えておく
scoreboard objectives add test.owner dummy

# 水平ダッシュ用のmannequin代理(test:magic/dash/)が生まれたgametimeと、
# ネイティブimpulseが実際にそのtickで解決した(= 持ち主を降ろしてよい)印
scoreboard objectives add test.dash.birth dummy
scoreboard objectives add test.dash.ready dummy
# 代理が他のエンティティを押し出さないための専用チーム(名前・衝突とも非表示)
team add test.dash
team modify test.dash collisionRule never
team modify test.dash nametagVisibility never

# ターン制用
 scoreboard objectives add test.battle.id dummy
 scoreboard objectives add test.battle.turn_order dummy
# 戦闘の参加者: 味方か敵の列の中の番号(0から)。立ち位置は test:battle/slot/tp が決める
 scoreboard objectives add test.battle.slot dummy
# 逃げたプレイヤー: 離すまでに待った tick 数、その後は猶予の残り(負の tick 数から 0 へ数え上げる。test:battle/action/flee/wait)
 scoreboard objectives add test.battle.flee_wait dummy
 scoreboard objectives add test.battle.current_turn dummy
 scoreboard objectives add test.battle.member_count dummy
 scoreboard objectives add test.battle.next_id dummy

 scoreboard objectives add test.battle.acting dummy
 scoreboard objectives add test.battle.enemy_delay dummy
# 戦闘マーカー: プレイヤーの手番の残り時間(tick)。test:battle/turn/timer_tick
 scoreboard objectives add test.battle.turn_timer dummy
# プレイヤー: ログアウトするたびに増える。test:battle/rejoinがログインし直したときに戦闘の状態を整える
 scoreboard objectives add test.leave_game minecraft.custom:minecraft.leave_game
 scoreboard objectives add test.battle.awaiting_skill dummy
 scoreboard objectives add test.settings.battle_ui dummy
 scoreboard objectives add test.battle.chat_select trigger
 scoreboard objectives add test.battle.skill_select trigger
 scoreboard objectives add test.battle.skill_effect trigger
 scoreboard objectives add test.battle.active_skill_select trigger
 scoreboard objectives add test.battle.item_select trigger
 scoreboard objectives add test.battle.awaiting_target dummy
 scoreboard objectives add test.battle.target_select trigger
 scoreboard objectives add test.battle.pending_target_action dummy
 scoreboard objectives add test.battle.target_max dummy
 scoreboard objectives add test.battle.turn_start_retry dummy
 scoreboard objectives add test.arena.occupied dummy
 scoreboard objectives add test.battle.arena dummy

 scoreboard objectives add test.battle.return_x dummy
 scoreboard objectives add test.battle.return_y dummy
 scoreboard objectives add test.battle.return_z dummy
# ステータス用
 scoreboard objectives add test.status.level dummy
 scoreboard objectives add test.status.exp dummy
# 敵を倒したときに、倒した人それぞれに渡すバニラの経験値(ポイント)。敵ごと(シートの敵タブのバニラ経験値)
scoreboard objectives add test.vanilla_exp dummy
 scoreboard objectives add test.status.skill_point dummy

 scoreboard objectives add test.status.atk.hi dummy
 scoreboard objectives add test.status.atk.lo dummy
 
 scoreboard objectives add test.status.def.hi dummy
 scoreboard objectives add test.status.def.lo dummy
 
 scoreboard objectives add test.status.hp_max.hi dummy
 scoreboard objectives add test.status.hp_max.lo dummy
 scoreboard objectives add test.status.hp.hi dummy
 scoreboard objectives add test.status.hp.lo dummy
 scoreboard objectives add test.status.alive dummy
 # シールド(大きな数)と、その残り時間(秒)
 scoreboard objectives add test.status.shield.hi dummy
 scoreboard objectives add test.status.shield.lo dummy
 scoreboard objectives add test.shield.time dummy
 # 聖騎士の加護: 受けている上がり分と、掛ける人の値
 scoreboard objectives add test.aura.crit_damage dummy
 scoreboard objectives add test.aura.effect_damage dummy
 scoreboard objectives add test.aura.give.crit_damage dummy
 scoreboard objectives add test.aura.give.effect_damage dummy
 
 scoreboard objectives add test.status.crit_rate dummy
 scoreboard objectives add test.status.crit_damage dummy
 
 scoreboard objectives add test.status.effect_damage dummy
 scoreboard objectives add test.status.magic_efficiency dummy
 
 scoreboard objectives add test.status.mp_max.hi dummy
 scoreboard objectives add test.status.mp_max.lo dummy
 scoreboard objectives add test.status.mp.hi dummy
 scoreboard objectives add test.status.mp.lo dummy
 
 scoreboard objectives add test.status.burnout dummy
 scoreboard objectives add test.ui.bar_hold dummy
 scoreboard objectives add test.magic.wand_bonus dummy
 scoreboard objectives add test.status.divergence dummy
 
 scoreboard objectives add test.status.mp_regene.hi dummy
 scoreboard objectives add test.status.mp_regene.lo dummy
 scoreboard objectives add test.status.hp_regene.hi dummy
 scoreboard objectives add test.status.hp_regene.lo dummy
 
 scoreboard objectives add test.status.downed_timer dummy

 scoreboard objectives add test.hp_display.cur.hi dummy
 scoreboard objectives add test.hp_display.cur.lo dummy
 scoreboard objectives add test.hp_display.max.hi dummy
 scoreboard objectives add test.hp_display.max.lo dummy
 scoreboard objectives add test.hp_display.vis dummy

 scoreboard objectives add test.settings.damage_display dummy
 scoreboard objectives add test.damage_pop.hi dummy
 scoreboard objectives add test.damage_pop.lo dummy
 scoreboard objectives add test.damage_pop.life dummy
 
# 基礎ステータス用
 scoreboard objectives add test.status.base.atk.hi dummy
 scoreboard objectives add test.status.base.atk.lo dummy
 
 scoreboard objectives add test.status.base.def.hi dummy
 scoreboard objectives add test.status.base.def.lo dummy
 
 scoreboard objectives add test.status.base.hp_max.hi dummy
 scoreboard objectives add test.status.base.hp_max.lo dummy
 
 scoreboard objectives add test.status.base.crit_rate dummy
 scoreboard objectives add test.status.base.crit_damage dummy
 
 scoreboard objectives add test.status.base.effect_damage dummy
 scoreboard objectives add test.status.base.magic_efficiency dummy
 
 scoreboard objectives add test.status.base.mp_max.hi dummy
 scoreboard objectives add test.status.base.mp_max.lo dummy
 
 scoreboard objectives add test.status.base.divergence dummy
 
 scoreboard objectives add test.status.base.mp_regene.hi dummy
 scoreboard objectives add test.status.base.mp_regene.lo dummy
 scoreboard objectives add test.status.base.hp_regene.hi dummy
 scoreboard objectives add test.status.base.hp_regene.lo dummy
# バフ/デバフ用
# test.buff.<ステータス名> は「バフ由来の増減の蓄積値」。test.status.<名前>を直接書くと
# status/updateが装備から組み立て直すときに消えてしまうため、必ずこちらを経由する
# (実効値への反映は test:status/compose。台帳が合計を書く)。レジストリは test:init/asset/buff/buffs
 scoreboard objectives add test.buff.atk.hi dummy
 scoreboard objectives add test.buff.atk.lo dummy
 scoreboard objectives add test.buff.def.hi dummy
 scoreboard objectives add test.buff.def.lo dummy
 scoreboard objectives add test.buff.hp_max.hi dummy
 scoreboard objectives add test.buff.hp_max.lo dummy
 scoreboard objectives add test.buff.mp_max.hi dummy
 scoreboard objectives add test.buff.mp_max.lo dummy
 scoreboard objectives add test.buff.crit_rate dummy
 scoreboard objectives add test.buff.crit_damage dummy
 scoreboard objectives add test.buff.effect_damage dummy
 scoreboard objectives add test.buff.magic_efficiency dummy
 scoreboard objectives add test.buff.divergence dummy
 scoreboard objectives add test.buff.hp_regene.hi dummy
 scoreboard objectives add test.buff.hp_regene.lo dummy
 scoreboard objectives add test.buff.mp_regene.hi dummy
 scoreboard objectives add test.buff.mp_regene.lo dummy
# ステータスの数に比例するぶん(乗率 test.buff.m.<名前>・参照用の固定値 test.buff.flat.<名前>・
# 装備ぶんのキャッシュ test.status.gear.<名前>)は、上の一覧から自動生成したものを呼んで作る
 function test:init/generated/stat_scores

# バフ処理のループ用。イベント関数が test.temporary を自由に使えるよう、
# 進行状態は専用のobjectiveに持つ(共有スコアが入れ子呼び出しで壊れるのを避けるため)
 scoreboard objectives add test.buff.work dummy

# 魔法要素の習得状況と、戦闘中の詠唱で使うと選んだタイプ/効果は
# oh_my_datの個別ストレージ(_[-4]×8.test.magic.known / .test.magic.select)に保持する。
# タイプ・効果を増やすたびにobjectiveを足さずに済むようにするため(レジストリはtest:init/asset/magic/)

# 職業(job)用。職業ごとのレベル/EXP/スキルポイント/解放済みスキルはoh_my_datの個別ストレージ
# (_[-4]×8.test.job.unlocked.<job_id> / .test.job.data.<job_id> / .test.job.skill_order)に保持する
# (「習得済み魔法」と同じ理由。職業を増やしてもobjectiveを足さずに済む。レジストリはtest:init/asset/job/)
 scoreboard objectives add test.job_bonus.atk.hi dummy
 scoreboard objectives add test.job_bonus.atk.lo dummy
 scoreboard objectives add test.job_bonus.def.hi dummy
 scoreboard objectives add test.job_bonus.def.lo dummy
 scoreboard objectives add test.job_bonus.hp_max.hi dummy
 scoreboard objectives add test.job_bonus.hp_max.lo dummy
 scoreboard objectives add test.job_bonus.mp_max.hi dummy
 scoreboard objectives add test.job_bonus.mp_max.lo dummy
 scoreboard objectives add test.job_bonus.crit_rate dummy
 scoreboard objectives add test.job_bonus.crit_damage dummy
 scoreboard objectives add test.job_bonus.effect_damage dummy
 scoreboard objectives add test.job_bonus.magic_efficiency dummy
 scoreboard objectives add test.job_bonus.divergence dummy
 scoreboard objectives add test.job_bonus.hp_regene.hi dummy
 scoreboard objectives add test.job_bonus.hp_regene.lo dummy
 scoreboard objectives add test.job_bonus.mp_regene.hi dummy
 scoreboard objectives add test.job_bonus.mp_regene.lo dummy
# プレイヤーレベルによる共通の成長(test:status/level_bonus。.level は組み直したときのレベル)
 scoreboard objectives add test.level_bonus.atk.hi dummy
 scoreboard objectives add test.level_bonus.atk.lo dummy
 scoreboard objectives add test.level_bonus.def.hi dummy
 scoreboard objectives add test.level_bonus.def.lo dummy
 scoreboard objectives add test.level_bonus.hp_max.hi dummy
 scoreboard objectives add test.level_bonus.hp_max.lo dummy
 scoreboard objectives add test.level_bonus.mp_max.hi dummy
 scoreboard objectives add test.level_bonus.mp_max.lo dummy
 scoreboard objectives add test.level_bonus.crit_rate dummy
 scoreboard objectives add test.level_bonus.crit_damage dummy
 scoreboard objectives add test.level_bonus.effect_damage dummy
 scoreboard objectives add test.level_bonus.magic_efficiency dummy
 scoreboard objectives add test.level_bonus.divergence dummy
 scoreboard objectives add test.level_bonus.hp_regene.hi dummy
 scoreboard objectives add test.level_bonus.hp_regene.lo dummy
 scoreboard objectives add test.level_bonus.mp_regene.hi dummy
 scoreboard objectives add test.level_bonus.mp_regene.lo dummy
 scoreboard objectives add test.level_bonus.level dummy

# 職業関連のループ処理・一時判定用(test.buff.workと同じ理由で専用のobjectiveに分ける。
# 職業の判定処理からbuff/apply_list等の別系統の関数を呼ぶことがあるため、共有スコアの衝突を避ける)
 scoreboard objectives add test.job.work dummy
# ターン制で自分の手番が来た回数(職業スキルのクールダウンをターンで数える。test:job/skill/cd/)
 scoreboard objectives add test.job.turns dummy
# 職業のユニークスキルの効果(test:job/skill/passive/。取得済みなら test:job/recalc_bonus が毎回組み直す)
#   split: 投射の弾が分裂する(1 / 0)。blood_rate: MPの代わりにHPで払う比率(%。0 ならMPで払う)
 scoreboard objectives add test.job.split dummy
 scoreboard objectives add test.job.blood_rate dummy

# 防具・アクセサリー(test:equip/recalc)が集計した装備の合計。値は×100(status/updateの内部の倍率と同じ)。
# status/updateが $(status)_add / $(status)_m を読むので、ステータスごとに両方を必ず用意しておくこと
 scoreboard objectives add test.equip.atk_add.hi dummy
 scoreboard objectives add test.equip.atk_add.lo dummy
 scoreboard objectives add test.equip.atk_m dummy
 scoreboard objectives add test.equip.def_add.hi dummy
 scoreboard objectives add test.equip.def_add.lo dummy
 scoreboard objectives add test.equip.def_m dummy
 scoreboard objectives add test.equip.hp_max_add.hi dummy
 scoreboard objectives add test.equip.hp_max_add.lo dummy
 scoreboard objectives add test.equip.hp_max_m dummy
 scoreboard objectives add test.equip.mp_max_add.hi dummy
 scoreboard objectives add test.equip.mp_max_add.lo dummy
 scoreboard objectives add test.equip.mp_max_m dummy
 scoreboard objectives add test.equip.crit_rate_add dummy
 scoreboard objectives add test.equip.crit_rate_m dummy
 scoreboard objectives add test.equip.crit_damage_add dummy
 scoreboard objectives add test.equip.crit_damage_m dummy
 scoreboard objectives add test.equip.effect_damage_add dummy
 scoreboard objectives add test.equip.effect_damage_m dummy
 scoreboard objectives add test.equip.magic_efficiency_add dummy
 scoreboard objectives add test.equip.magic_efficiency_m dummy
 scoreboard objectives add test.equip.divergence_add dummy
 scoreboard objectives add test.equip.divergence_m dummy
 scoreboard objectives add test.equip.hp_regene_add.hi dummy
 scoreboard objectives add test.equip.hp_regene_add.lo dummy
 scoreboard objectives add test.equip.hp_regene_m dummy
 scoreboard objectives add test.equip.mp_regene_add.hi dummy
 scoreboard objectives add test.equip.mp_regene_add.lo dummy
 scoreboard objectives add test.equip.mp_regene_m dummy
# 属性耐性(%)。test:equip/recalcが ÷100 して test.<属性>_resist に入れる
 scoreboard objectives add test.equip.fire_resist_add dummy
 scoreboard objectives add test.equip.water_resist_add dummy
 scoreboard objectives add test.equip.wood_resist_add dummy
 scoreboard objectives add test.equip.metal_resist_add dummy
 scoreboard objectives add test.equip.earth_resist_add dummy
 scoreboard objectives add test.equip.physics_resist_add dummy
# 4部位のセット効果(特殊効果)を1つ以上持っていれば1。test:equip/eventが、持っていない人のために
# #oh_my_dat:please(個別ストレージの切り替え)を呼ばずに済ませる判定に使う
 scoreboard objectives add test.equip.has_effects dummy
# 防具の自動発動の魔法(魔法付与台で付けたもの)を1つ以上着ていれば1。test:equip/eventの門番(has_effectsと同じ理由)
 scoreboard objectives add test.equip.has_procs dummy
# しきい値型のイベント(HP低下時など)の枠に中身があれば1。tickで見張る人を絞る(test:equip/proc/watch/recalc)
 scoreboard objectives add test.equip.has_watch dummy

# 機械(マーカー)の蓄えた燃料(×100。100で燃料の消費量100の処理1回分)、今の処理の進み具合(×100。筐体の処理速度ずつ増える)、
# 次に使う搬出口の番号、機械ごとの番号(ゴーストの持ち主の目印。#machine_next が最後に振った番号)
 scoreboard objectives add test.machine.fuel dummy
 scoreboard objectives add test.machine.progress dummy
 scoreboard objectives add test.machine.out_rr dummy
 scoreboard objectives add test.machine.id dummy

# 工場(test:factory)の区画の番号(プレイヤー。1から。#factory_next が最後に割り当てた番号)
 scoreboard objectives add test.factory.plot dummy
# 工場の鍵を最後に使ったゲーム時間(右クリックを押している間は毎tick発火するので、1秒あけるため)
 scoreboard objectives add test.factory.cooldown dummy

# 観測鏡: 今のものを見始めたゲーム時間と、最後に右クリックを押していたゲーム時間(test:research/scan/use)
 scoreboard objectives add test.research.scan_start dummy
 scoreboard objectives add test.research.scan_last dummy
# 相の量を用意したか(test:aspect/start)。量そのものは test.aspect.<id>(init/asset/research/generated/aspects で作る)
 scoreboard objectives add test.aspect.ready dummy

# お金: 口座の残高(G。持ち歩くコインはアイテム。test:money/)
 scoreboard objectives add test.money dummy
# プレイヤーの番号(1から。#pid_next が最後に配った番号)。店・銀行のトロッコの持ち主と、UIアイテムの印に使う
 scoreboard objectives add test.pid dummy
# 会話: 選択肢のボタン(/trigger test.talk set <通し番号×10+番号>)と、ノードを出した通し番号(古いボタンを効かなくする)
 scoreboard objectives add test.talk trigger
 scoreboard objectives add test.talk_seq dummy
# クエストの一覧(/trigger test.quest。いつでも使える)
 scoreboard objectives add test.quest trigger
# デバッグメニューのボタン(/trigger test.ui.dialog.debug set <欄の値×10000+ボタンの番号>。番号はメニューを開いたときにその人へ控えたコマンドの順番)
 scoreboard objectives add test.ui.dialog.debug trigger
# プレイヤー用の Dialog のボタン(/trigger test.ui.dialog set <通し番号×1000+番号>。1〜999 はメニューの決まったボタン)と、その人が最後に開いた画面の通し番号
 scoreboard objectives add test.ui.dialog trigger
 scoreboard objectives add test.ui.dialog.seq dummy
# 職業スキルのリセットの確認ボタン(Jobステーションのころのもの。今はジョブの Dialog で確かめる)を消す(ないときは何もしない)
scoreboard objectives remove test.job_reset
# Dialog のボタンの前の名前(test.ui.dialog / .seq / .debug に変えた)を消す(ないときは何もしない)
scoreboard objectives remove test.ui
scoreboard objectives remove test.ui_seq
scoreboard objectives remove test.debug_ui
# 店・銀行のトロッコ: 持ち主の番号(トロッコ)と、目線がNPCから外れて続いたtick数(プレイヤー)
 scoreboard objectives add test.npc.cart_owner dummy
 scoreboard objectives add test.npc.cart_lost dummy
# 店のトロッコの品物のページ(トロッコ。0から)
 scoreboard objectives add test.npc.cart_page dummy

# デバッグ用
 scoreboard objectives add test.debug.enabled dummy
 scoreboard objectives add test.debug.display dummy