#> test:init/asset/
# 定数(手番の制限時間・アクセサリーの数など)はスプレッドシートから生成している(tools/datasheet/generate.ps1)
# @within function test:init/
function test:init/asset/generated/config

# アイテムの版(古いアイテムを今の形にする仕組み。test:item/refresh/run)
function test:init/asset/item/version

# 武器の宣言はスプレッドシートから生成している(tools/datasheet/generate.ps1)
function test:init/asset/generated/weapons

# 魔法の要素の一覧(elements)と、コストや威力などの数値(values)はスプレッドシートから生成する。
# 「どの組み合わせが何になるか」の表(combos)もスプレッドシートから生成する
function test:init/asset/magic/types
function test:init/asset/magic/generated/elements
function test:init/asset/magic/generated/values
function test:init/asset/magic/generated/combos
function test:init/asset/icon/generated/magic_plates
function test:init/asset/icon/generated/hud

# 信頼済みの組み立て列(コード側が使う既定の魔法構成)はスプレッドシートから生成する。魔法の数値・組み合わせの後に読む
function test:init/asset/action/generated/recipes

# 特殊素材の効果(右クリック/命中時)はスプレッドシートから生成する。魔法構成の後に読む
function test:init/asset/action/generated/materials

# バフの一覧は手書き、時間・段数・効果量はスプレッドシートから生成して上書きする
function test:init/asset/buff/buffs
function test:init/asset/buff/generated/values

# プレイヤーレベルによる共通の成長(「プレイヤー初期値」タブの「レベル成長」)
function test:init/asset/status/generated/growth
# 聖騎士の加護(test:shield/aura)が上げるステータス
data modify storage test: asset.aura_stat set value {crit_damage:1b,effect_damage:1b}

function test:init/asset/job/

function test:init/asset/equip/

function test:init/asset/rune/

function test:init/asset/consumable/

function test:init/asset/material/

function test:init/asset/enemy/

# 採掘(原石・鉱山・ツルハシ)
function test:init/asset/ore/
function test:init/asset/mine/
function test:init/asset/pickaxe/

# 機械(原石を加工するマルチブロック)。形は手書き
function test:init/asset/machine
function test:init/asset/refine/

# 採取(採取ポイント・採取の道具)
function test:init/asset/gather/
function test:init/asset/fish/

# 農耕(普通の作物のドロップ・魔法作物)
function test:init/asset/crop/
function test:init/asset/research/
function test:init/asset/recipe/
function test:init/asset/money
function test:init/asset/shop/
function test:init/asset/enchant/
function test:init/asset/npc/
function test:init/asset/quest/

function test:init/asset/station

function test:init/asset/debug/rng

# メニュー(G キーとポーズ画面)のボタンで呼ぶ関数。ボタンの名前と説明は data/test/dialog/menu.json(どちらも「メニュー」タブから生成)
function test:init/asset/menu/generated/menu
