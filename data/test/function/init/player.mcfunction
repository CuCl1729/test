#> test:init/player
# 基礎ステータスを設定し、実効値(status/update)とHP/MPの初期値を反映する
# @context 初期化対象のプレイヤー
# @within function test:status/regene/

function test:init/asset/status/vanilla

# 解放済み職業のレベルボーナスを、装備からの組み立て(status/update)より先に用意しておく
function #oh_my_dat:please
function test:job/recalc_bonus

function test:status/update {status:"atk"}
function test:status/update {status:"def"}
function test:status/update {status:"hp_max"}
function test:status/update {status:"mp_max"}
function test:status/update {status:"crit_rate"}
function test:status/update {status:"crit_damage"}
function test:status/update {status:"effect_damage"}
function test:status/update {status:"magic_efficiency"}
function test:status/update {status:"divergence"}
function test:status/update {status:"mp_regene"}
function test:status/update {status:"hp_regene"}

scoreboard players operation @s test.status.hp.hi = @s test.status.hp_max.hi
scoreboard players operation @s test.status.hp.lo = @s test.status.hp_max.lo
function test:status/hp/sync
scoreboard players operation @s test.status.mp.hi = @s test.status.mp_max.hi
scoreboard players operation @s test.status.mp.lo = @s test.status.mp_max.lo

# 1=チャット表示 2=頭上ポップアップ 3=両方
scoreboard players set @s test.settings.damage_display 3

function test:job/advancement/sync
