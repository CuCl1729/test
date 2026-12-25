---------------------------- MODULE KillRewards ----------------------------
(* Kill rewards of the data pack (namespace test).                           *)
(* Promise: every enemy that is killed and removed was paid exactly once     *)
(* (test:battle/reward/grant: drops, exp, job exp, quest kill progress).     *)
(*                                                                           *)
(* One server tick is the fixed order of test:tick (tick.mcfunction), with   *)
(* player-driven actions (advancement triggers) between ticks. Only what     *)
(* decides who gets paid is modelled: where the enemy is, whether it is at   *)
(* HP <= 0, its tags (kill, battle_reward_pending, battle_killed), and how   *)
(* often grant_reward ran for it. Damage is abstracted to "lethal or none".  *)
(* The CONSTANTS below are facts read from the code by run.ps1 on each run.  *)
EXTENDS Naturals

CONSTANTS
  Enemies,
  KillTagsPending,            \* damage/kill: battle_member enemy -> battle_reward_pending
  KillTagsBattleKilled,       \* damage/kill: battle_member enemy -> battle_killed
  FieldKillSkipsMember,       \* tick: battle/reward/field_kill selector has tag=!battle_member
  FieldKillSkipsBattleKilled, \* tick: battle/reward/field_kill selector has tag=!battle_killed
  AttackSkipsMember,          \* attack/damage: hit_apply selector has tag=!battle_member
  MagicSkipsMember,           \* projectile/move/body + magic/aoe/apply (magic/hit) skip battle_member
  BuffStepBeforeProcAll,      \* battle/turn_end: buff/step runs before proc_all
  ProcAllBeforeCheckEnd,      \* battle/turn_end: proc_all runs before check_end
  FlushPaysPending,           \* tick: battle/reward/flush pays kill + battle_reward_pending before kill @e[tag=kill]
  EndSettlesBeforeReturn      \* battle/close/end: buff/clear and reward_flush for this battle run before the return_member lines

VARIABLES
  pc,      \* phase of the tick
  step,    \* position inside battle/turn_end
  loc,     \* "action" | "turn" (field maps) | "arena" (battle_member) | "gone" (entity killed)
  up,      \* test.status.hp >= 1
  killT,   \* tag kill
  pend,    \* tag battle_reward_pending
  bkill,   \* tag battle_killed
  paid     \* times test:battle/reward/grant ran with @s = this enemy

vars == <<pc, step, loc, up, killT, pend, bkill, paid>>

Live(e) == loc[e] # "gone"
InArena == {e \in Enemies : loc[e] = "arena"}
TE == IF ProcAllBeforeCheckEnd
        THEN IF BuffStepBeforeProcAll THEN <<"buff", "proc", "check">> ELSE <<"proc", "buff", "check">>
        ELSE IF BuffStepBeforeProcAll THEN <<"buff", "check", "proc">> ELSE <<"check", "proc", "buff">>

(* damage/.mcfunction line "if hp ..0 run function test:damage/kill"; damage/kill.mcfunction *)
Kill(e) ==
  /\ up'    = [up EXCEPT ![e] = FALSE]
  /\ pend'  = [pend EXCEPT ![e] = pend[e] \/ (KillTagsPending /\ loc[e] = "arena" /\ ~killT[e])]
  /\ bkill' = [bkill EXCEPT ![e] = bkill[e] \/ (KillTagsBattleKilled /\ loc[e] = "arena")]
  /\ killT' = [killT EXCEPT ![e] = TRUE]

(* A lethal hit on some live enemy at HP >= 1 that the hit path may target, or no kill. *)
MayKill(canHit(_)) ==
  \/ \E e \in Enemies : Live(e) /\ up[e] /\ canHit(e) /\ Kill(e)
  \/ UNCHANGED <<up, killT, pend, bkill>>

SwordCanHit(e) == loc[e] # "arena" \/ ~AttackSkipsMember
MagicCanHit(e) == loc[e] # "arena" \/ ~MagicSkipsMember
AnyCanHit(e)   == TRUE

(* battle/close/end. Ending clears this battle's buffs (buff/clear); an expire damage row may kill a battle
   enemy at HP >= 1 (damage/kill tags it while it is still a battle_member). If EndSettlesBeforeReturn,
   battle/close/end clears and runs reward_flush for this battle's battle_reward_pending enemies while the
   members still hold the battle id. Then return_member (alive) / return_member_defeated (HP <= 0, HP reset
   to max) set the battle id to 0, remove battle_member and teleport into test:turn. *)
EndBattle ==
  \E dying \in SUBSET {e \in InArena : up[e]} :
    LET pend1(x)  == pend[x] \/ (KillTagsPending /\ x \in dying /\ ~killT[x])
        settle(x) == EndSettlesBeforeReturn /\ loc[x] = "arena" /\ pend1(x)
    IN /\ killT' = [x \in Enemies |-> killT[x] \/ x \in dying]
       /\ bkill' = [x \in Enemies |-> bkill[x] \/ (KillTagsBattleKilled /\ x \in dying)]
       /\ paid'  = [x \in Enemies |-> IF settle(x) THEN paid[x] + 1 ELSE paid[x]]
       /\ pend'  = [x \in Enemies |-> IF settle(x) THEN FALSE ELSE pend1(x)]
       /\ loc'   = [x \in Enemies |-> IF loc[x] = "arena" THEN "turn" ELSE loc[x]]
       /\ up'    = [x \in Enemies |-> IF loc[x] = "arena" THEN TRUE ELSE up[x]]

(* battle/start + enter_arena: a live field enemy in test:turn at HP >= 1 joins a battle
   (contact by field AI, or a non-lethal first strike). One battle instance is modelled. *)
StartBattle ==
  /\ InArena = {}
  /\ \E joined \in SUBSET {e \in Enemies : loc[e] = "turn" /\ up[e]} :
       /\ joined # {}
       /\ loc' = [e \in Enemies |-> IF e \in joined THEN "arena" ELSE loc[e]]

Init ==
  /\ pc = "player" /\ step = 1
  /\ loc \in [Enemies -> {"action", "turn"}]
  /\ up = [e \in Enemies |-> TRUE]
  /\ killT = [e \in Enemies |-> FALSE]
  /\ pend = [e \in Enemies |-> FALSE]
  /\ bkill = [e \in Enemies |-> FALSE]
  /\ paid = [e \in Enemies |-> 0]

(* Between ticks: trigger/left_click -> attack/ (sword), trigger/right_click/mainhand ->
   magic/ (aoe hits at once), or a non-lethal hit / contact that starts a battle. *)
Player ==
  /\ pc = "player" /\ pc' \in {"player", "projectiles"}
  /\ \/ MayKill(SwordCanHit) /\ UNCHANGED loc
     \/ MayKill(MagicCanHit) /\ UNCHANGED loc
     \/ StartBattle /\ UNCHANGED <<up, killT, pend, bkill>>
  /\ UNCHANGED <<step, paid>>

(* tick line: projectile/move -> magic/hit for a projectile cast earlier. *)
Projectiles ==
  /\ pc = "projectiles" /\ pc' \in {"projectiles", "battle"}
  /\ \/ MayKill(MagicCanHit) /\ UNCHANGED loc
     \/ StartBattle /\ UNCHANGED <<up, killT, pend, bkill>>
  /\ UNCHANGED <<step, paid>>

(* tick line: battle/tick. Either no turn ends this tick, the acting player flees
   (action/flee ends the battle without a result), or an action (attack, skill, item,
   enemy AI, equipment proc) possibly kills a battle enemy and turn_end runs. *)
BattleAct ==
  /\ pc = "battle" /\ step = 1
  /\ \/ InArena = {} /\ pc' = "fieldai" /\ UNCHANGED <<step, loc, up, killT, pend, bkill, paid>>
     \/ InArena # {} /\ pc' = "fieldai" /\ UNCHANGED <<step, loc, up, killT, pend, bkill, paid>>
     \/ InArena # {} /\ pc' = "fieldai" /\ EndBattle /\ UNCHANGED step
     \/ InArena # {} /\ pc' = "turnend" /\ step' = 1
        /\ \E e \in InArena : up[e] /\ Kill(e) /\ UNCHANGED <<loc, paid>>

TurnEnd ==
  /\ pc = "turnend"
  /\ \/ /\ TE[step] = "buff"   \* buff/step: poison on the actor may kill it
        /\ \/ \E e \in InArena : up[e] /\ Kill(e)
           \/ UNCHANGED <<up, killT, pend, bkill>>
        /\ UNCHANGED <<loc, paid>>
     \/ /\ TE[step] = "proc"   \* battle/turn/proc_all -> grant_reward for battle_reward_pending
        /\ paid' = [x \in Enemies |-> IF loc[x] = "arena" /\ pend[x] THEN paid[x] + 1 ELSE paid[x]]
        /\ pend' = [x \in Enemies |-> IF loc[x] = "arena" THEN FALSE ELSE pend[x]]
        /\ UNCHANGED <<loc, up, killT, bkill>>
     \/ /\ TE[step] = "check"  \* battle/close/check_end -> end_victory when no battle enemy is at HP >= 1
        /\ IF \A e \in InArena : ~up[e] THEN EndBattle ELSE UNCHANGED <<loc, up, killT, pend, bkill, paid>>
  /\ IF step = 3 THEN pc' = "fieldai" /\ step' = 1 ELSE pc' = "turnend" /\ step' = step + 1

(* tick line: battle/field_ai/tick for enemies in test:turn at HP >= 1, not battle_member. *)
FieldAI ==
  /\ pc = "fieldai" /\ pc' = "continuous"
  /\ \/ StartBattle
     \/ UNCHANGED loc
  /\ UNCHANGED <<step, up, killT, pend, bkill, paid>>

(* tick line: buff/tick_second_all, only outside test:turn and test:arena: poison may kill. *)

(* Continuous beams, fields and source emissions run after field AI, before poison/reward/removal. Repetition covers multiple sources in one tick. *)
(* A field leave/cleanup can expire a buff after battle entry, outside turn_end. *)
Continuous ==
  /\ pc = "continuous" /\ pc' \in {"continuous", "poison"}
  /\ \/ MayKill(AnyCanHit) /\ UNCHANGED loc
     \/ StartBattle /\ UNCHANGED <<up, killT, pend, bkill>>
  /\ UNCHANGED <<step, paid>>

Poison ==
  /\ pc = "poison" /\ pc' = "fieldkill"
  /\ \/ \E e \in Enemies : loc[e] = "action" /\ up[e] /\ Kill(e)
     \/ UNCHANGED <<up, killT, pend, bkill>>
  /\ UNCHANGED <<step, loc, paid>>

(* tick line: execute as @e[tag=kill,tag=enemy,...] run function test:battle/reward/field_kill *)
FieldPaid(e) ==
  /\ Live(e) /\ killT[e]
  /\ (loc[e] # "arena" \/ ~FieldKillSkipsMember)
  /\ (~bkill[e] \/ ~FieldKillSkipsBattleKilled)
FieldKill ==
  /\ pc = "fieldkill" /\ pc' = "flush"
  /\ paid' = [x \in Enemies |-> IF FieldPaid(x) THEN paid[x] + 1 ELSE paid[x]]
  /\ pend' = [x \in Enemies |-> IF FieldPaid(x) THEN FALSE ELSE pend[x]]
  /\ UNCHANGED <<step, loc, up, killT, bkill>>

(* tick line: execute as @e[tag=kill,tag=battle_reward_pending] run function test:battle/reward/flush.
   A battle enemy killed outside turn_end (a buff expiring when a field is left) is paid to its battle's
   members before removal. grant_reward removes battle_reward_pending, so proc_all never pays it again.
   reward_flush pays the players whose battle id equals the enemy's. Once the battle ended (the enemy is in
   test:turn with battle id 0) nobody receives it: grant_reward runs, but the reward is lost. *)
Flush ==
  /\ pc = "flush" /\ pc' = "remove"
  /\ paid' = [x \in Enemies |-> IF FlushPaysPending /\ Live(x) /\ killT[x] /\ pend[x] /\ loc[x] = "arena" THEN paid[x] + 1 ELSE paid[x]]
  /\ pend' = [x \in Enemies |-> IF FlushPaysPending /\ Live(x) /\ killT[x] THEN FALSE ELSE pend[x]]
  /\ UNCHANGED <<step, loc, up, killT, bkill>>

(* tick line: kill @e[tag=kill] *)
Remove ==
  /\ pc = "remove" /\ pc' = "player"
  /\ loc' = [x \in Enemies |-> IF killT[x] THEN "gone" ELSE loc[x]]
  /\ killT' = [x \in Enemies |-> FALSE]
  /\ UNCHANGED <<step, up, pend, bkill, paid>>

Next == Player \/ Projectiles \/ BattleAct \/ TurnEnd \/ FieldAI \/ Continuous \/ Poison \/ FieldKill \/ Flush \/ Remove

Spec == Init /\ [][Next]_vars

(* No enemy is paid twice (duplicated drops, exp and quest progress). *)
AtMostOnce == \A e \in Enemies : paid[e] <= 1
(* An enemy that was killed and removed was paid (no lost reward). *)
PaidWhenRemoved == \A e \in Enemies : loc[e] = "gone" => paid[e] = 1
=============================================================================
