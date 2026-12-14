#> test:init/asset/enemy/generated/enemies
# 自動生成: tools/datasheet/generate.ps1。直接編集しない(スプレッドシートを直して再生成する)
# 敵の宣言(スプレッドシートの「敵」「敵のギミック」タブ)。asset.enemy.<id> = {name?, stats, resist, data}。
# stats は内部の値(×100済み)。出すのは test:asset/enemy/spawn {id}(test:asset/enemy/load が #enemy と storage test: enemy を作る)
# @within function test:init/**

data modify storage test: asset.enemy.dummy set value {stats:{hp:100000,mp:0,atk:{hi:0,lo:100},def:1000,coef:1000,crit_rate:0,crit_damage:0,exp:0,vexp:0},respawn:30,resist:{physics:20,fire:20,water:20,wood:20,metal:20,earth:20},data:{attack_element:"physics",buff_on_hit:[{id:"poison",stacks:1,chance:50}],material_drops:[{id:"bone",min:1,max:3}]}}
data modify storage test: asset.enemy_ids append value "dummy"
data modify storage test: asset.enemy.goblin set value {name:{text:"ゴブリン",color:"dark_green"},entity:"minecraft:zombie",stats:{hp:10000,mp:0,atk:{hi:0,lo:100},def:1000,coef:1000,crit_rate:0,crit_damage:0,exp:200,vexp:5},respawn:20,resist:{physics:20,fire:20,water:20,wood:20,metal:20,earth:20},data:{attack_element:"physics",buff_on_hit:[{id:"poison",stacks:1,chance:50}],material_drops:[{id:"bone",min:1,max:3},{id:"goblin_hide",min:1,max:2}],equip_drops:[{id:"goblin_helmet",chance:5},{id:"goblin_chestplate",chance:5},{id:"goblin_leggings",chance:5},{id:"goblin_boots",chance:5}],ai_field_enabled:1b,ai_action:{chase:10,range:1.8,interval:30,windup:8,radius:0,speed:0.15,wander:0.075},ai:{gimmicks:[{id:"enrage",weight:40,hp_below:30,cooldown:2,params:{buff:"atk_up",stacks:2}}]}}}
data modify storage test: asset.enemy_ids append value "goblin"
data modify storage test: asset.enemy.wisp set value {name:{text:"ウィスプ",color:"aqua"},entity:"minecraft:vex",stats:{hp:6000,mp:0,atk:{hi:0,lo:120},def:500,coef:1000,crit_rate:0,crit_damage:0,exp:250,vexp:5},respawn:25,resist:{physics:60,fire:0,water:0,wood:0,metal:0,earth:0},data:{attack_element:"water",material_drops:[{id:"mana_shard",min:1,max:2}],ai_field_enabled:1b,ai_action:{chase:12,range:2,interval:24,windup:6,radius:0,speed:0.2,wander:0.1}}}
data modify storage test: asset.enemy_ids append value "wisp"
data modify storage test: asset.enemy.golem set value {name:{text:"ゴーレム",color:"gray"},entity:"minecraft:iron_golem",stats:{hp:20000,mp:0,atk:{hi:0,lo:150},def:2000,coef:1000,crit_rate:0,crit_damage:0,exp:400,vexp:10},respawn:40,resist:{physics:0,fire:60,water:60,wood:60,metal:60,earth:60},data:{attack_element:"earth",material_drops:[{id:"stone_dust",min:1,max:3},{id:"bone",min:1,max:2}],ai_field_enabled:1b,ai_action:{chase:8,range:2.2,interval:50,windup:14,radius:0,speed:0.1,wander:0.05},ai:{gimmicks:[{id:"enrage",weight:40,hp_below:30,cooldown:2,params:{buff:"atk_up",stacks:2}}]}}}
data modify storage test: asset.enemy_ids append value "golem"
