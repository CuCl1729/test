#> test:init/asset/magic/generated/values
# 自動生成: tools/datasheet/generate.ps1。直接編集しない(スプレッドシートを直して再生成する)
# 魔法の要素の数値(スプレッドシートの「魔法の数値」タブ)。要素の一覧(init/asset/magic/generated/elements)に cost と params を足す。
# test:asset/magic/run が params と cost を asset/magic/<folder>/<id> にマクロ引数として渡す
# @within function test:init/**

data modify storage test: asset.magic.types[{id:"self"}] merge value {cost:20,params:{},desc:"自分に掛ける"}
data modify storage test: asset.magic.types[{id:"projectile"}] merge value {cost:50,params:{speed:100,range:20},desc:"弾を飛ばす"}
data modify storage test: asset.magic.types[{id:"aoe"}] merge value {cost:80,params:{radius:5},desc:"まわりにまとめて掛ける"}
data modify storage test: asset.magic.effects[{id:"fire"}] merge value {cost:50,params:{base:1000},desc:"火のダメージ"}
data modify storage test: asset.magic.effects[{id:"water"}] merge value {cost:50,params:{base:1000},desc:"水のダメージ"}
data modify storage test: asset.magic.effects[{id:"wood"}] merge value {cost:50,params:{base:1000},desc:"木のダメージ"}
data modify storage test: asset.magic.effects[{id:"metal"}] merge value {cost:50,params:{base:1000},desc:"金のダメージ"}
data modify storage test: asset.magic.effects[{id:"earth"}] merge value {cost:50,params:{base:1000},desc:"土のダメージ"}
data modify storage test: asset.magic.effects[{id:"atk"}] merge value {cost:100,params:{per_stack:1000,max_stacks:3},desc:"ダメージを上げる。重ねられる"}
data modify storage test: asset.magic.effects[{id:"atk_hp"}] merge value {cost:100,params:{per_stack:1000,max_stacks:3},desc:"最大HPでダメージを上げる。重ねられる"}
data modify storage test: asset.magic.effects[{id:"atk_mp"}] merge value {cost:100,params:{per_stack:1000,max_stacks:3},desc:"最大MPでダメージを上げる。重ねられる"}
data modify storage test: asset.magic.effects[{id:"atk_def"}] merge value {cost:100,params:{per_stack:1000,max_stacks:3},desc:"防御でダメージを上げる。重ねられる"}
data modify storage test: asset.magic.effects[{id:"gravity"}] merge value {cost:10,params:{gravity:100},desc:"弾が落ちながら飛ぶ。投射のみ"}
data modify storage test: asset.magic.effects[{id:"heal"}] merge value {cost:200,params:{ref:"effect_damage",percent:20,flat:0},desc:"HPを回復する"}
data modify storage test: asset.magic.effects[{id:"shield"}] merge value {cost:200,params:{ref:"def",percent:100,flat:3,duration:30},desc:"シールドを張る"}
data modify storage test: asset.magic.effects[{id:"range"}] merge value {cost:60,params:{per_stack:2,max_stacks:3},desc:"範囲を広げる。重ねられる"}
data modify storage test: asset.magic.effects[{id:"atk_up"}] merge value {cost:120,params:{max_stacks:3},desc:"攻撃力上昇を付ける"}
data modify storage test: asset.magic.effects[{id:"poison"}] merge value {cost:90,params:{max_stacks:3},desc:"毒を付ける"}
data modify storage test: asset.magic.effects[{id:"speed_up"}] merge value {cost:120,params:{max_stacks:3},desc:"加速を付ける"}
data modify storage test: asset.magic.effects[{id:"jump_up"}] merge value {cost:120,params:{max_stacks:3},desc:"跳躍を付ける"}
data modify storage test: asset.magic.effects[{id:"dash"}] merge value {cost:120,params:{distance:3},desc:"向いた方へ飛び出す。自己のみ"}
data modify storage test: asset.magic.effects[{id:"revive"}] merge value {cost:300,params:{percent:30},desc:"倒れた味方を起こす。範囲のみ"}
data modify storage test: asset.magic.types[{id:"place"}] merge value {cost:30,params:{life:30},desc:"その場に置く。後ろにつなぎが要る"}
data modify storage test: asset.magic.types[{id:"on_land"}] merge value {cost:0,params:{},desc:"弾が当たった所で次の段"}
data modify storage test: asset.magic.types[{id:"on_recast"}] merge value {cost:0,params:{},desc:"もう一度使うと次の段"}
data modify storage test: asset.magic.types[{id:"on_touch"}] merge value {cost:10,params:{radius:2},desc:"敵が近づくと次の段"}
data modify storage test: asset.magic.types[{id:"on_timer"}] merge value {cost:10,params:{seconds:3},desc:"時間が経つと次の段"}
data modify storage test: asset.magic.effects[{id:"blast"}] merge value {cost:60,params:{power:120,lift:80},desc:"まわりを吹き飛ばす。範囲のみ"}
data modify storage test: asset.magic.types[{id:"continuous"}] merge value {cost:150,params:{period:20,duration:10,mp_per_second:40},desc:"出し続ける。投射はビーム、範囲は場になる"}
data modify storage test: asset.magic.types[{id:"homing"}] merge value {cost:80,params:{radius:16,turn:180,delay_ticks:10},desc:"弾が近くの敵を追う"}
data modify storage test: asset.magic.types[{id:"periodic"}] merge value {cost:60,params:{interval:2,count:5},desc:"決まった間隔で次の段をくり返す"}
data modify storage test: asset.magic.effects[{id:"arc"}] merge value {cost:100,params:{count:2,radius:8,rate:70},desc:"弾が当たると、まだ当たっていない近くの敵へ跳ねる"}
