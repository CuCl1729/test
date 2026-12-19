#> test:init/asset/magic/effects
# 魔法効果のレジストリ。効果選択UI(チャット式/トロッコ式)はこの一覧を走査して描画するため、
# 効果を増やすときはここに1行足し、asset/magic/effect|status/<id>.mcfunction を作れば済む
# コストと数値(params)はスプレッドシートの「魔法の数値」タブから生成して上書きする(init/asset/magic/generated/values)。
# 要素の関数は test:asset/magic/run から cost と params をマクロ引数で受け取る
#
# id:            効果識別子(素材のcustom_data・関数名・ストレージのキーに使う)
# label:         UIに出す表示名
# color:         UIに出す色
# icon:          魔法台に出すアイコン(リソースパックの文字。tools/icons/icons.cjs)
# kind:          魔法台での種類(常に effect。asset.magic.kinds)。無いと魔法台に出ない
# item:          トロッコ式UIのアイコンに使うアイテム
# max:           選択状態を循環させる段階数(2なら0↔1のON/OFF、4なら0〜3の重ねがけ)
# category:      効果の系統。選択中のタイプのeffect_categoriesに含まれるものだけUIに出す
# requires_type: 指定したタイプが選ばれているときだけUIに出す(省略可)
# conflict:      競合グループ(省略可)。同じグループの別の要素とは同じ段に入れられない(test:magic/conflict/mark)
# stat:          威力上昇の仲間が見るステータス(test:damage/pre_magic_atk)
# folder:        アセット関数の置き場所(test:asset/magic/<folder>/<id>)
# name:          アイテム名に使う雰囲気名フラグメント(省略可。test:magic/build_nameがそのまま
#                storage test: magic.loot.name へ丸ごとコピーする形なので、既に整形済みのcompoundにしておく)
# @within function test:init/asset/

data remove storage test: asset.magic.effects

data modify storage test: asset.magic.effects append value {id:"fire",label:"火炎",color:"red",icon:"\uE021",kind:"effect",item:"fire_charge",max:2,category:"attack",folder:"effect",name:{italic:0b,color:"red",text:"Fire"}}
data modify storage test: asset.magic.effects append value {id:"water",label:"水流",color:"aqua",icon:"\uE022",kind:"effect",item:"water_bucket",max:2,category:"attack",folder:"effect",name:{italic:0b,color:"aqua",text:"Water"}}
data modify storage test: asset.magic.effects append value {id:"wood",label:"樹木",color:"green",icon:"\uE023",kind:"effect",item:"oak_sapling",max:2,category:"attack",folder:"effect",name:{italic:0b,color:"green",text:"Wood"}}
data modify storage test: asset.magic.effects append value {id:"metal",label:"金属",color:"gray",icon:"\uE024",kind:"effect",item:"iron_ingot",max:2,category:"attack",folder:"effect",name:{italic:0b,color:"gray",text:"Metal"}}
data modify storage test: asset.magic.effects append value {id:"earth",label:"大地",color:"gold",icon:"\uE025",kind:"effect",item:"clay_ball",max:2,category:"attack",folder:"effect",name:{italic:0b,color:"gold",text:"Earth"}}
data modify storage test: asset.magic.effects append value {id:"atk",label:"威力上昇",color:"gold",icon:"\uE0A0",kind:"effect",item:"redstone",max:4,category:"attack",folder:"status",conflict:"power",stat:"atk"}
data modify storage test: asset.magic.effects append value {id:"atk_hp",label:"HP威力上昇",color:"red",icon:"\uE0AA",kind:"effect",item:"red_dye",max:4,category:"attack",folder:"status",conflict:"power",stat:"hp_max"}
data modify storage test: asset.magic.effects append value {id:"atk_mp",label:"MP威力上昇",color:"aqua",icon:"\uE0AB",kind:"effect",item:"lapis_lazuli",max:4,category:"attack",folder:"status",conflict:"power",stat:"mp_max"}
data modify storage test: asset.magic.effects append value {id:"atk_def",label:"防御威力上昇",color:"gray",icon:"\uE0AC",kind:"effect",item:"iron_nugget",max:4,category:"attack",folder:"status",conflict:"power",stat:"def"}
data modify storage test: asset.magic.effects append value {id:"gravity",label:"重力",color:"gray",icon:"\uE0A1",kind:"effect",item:"feather",max:2,category:"attack",requires_type:"projectile",folder:"effect"}
data modify storage test: asset.magic.effects append value {id:"heal",label:"回復",color:"white",icon:"\uE077",kind:"effect",item:"ghast_tear",max:2,category:"support",folder:"effect",name:{italic:0b,color:"white",text:"Heal"}}
data modify storage test: asset.magic.effects append value {id:"arc",label:"連鎖",color:"yellow",icon:"\uE0AE",kind:"mod",item:"lightning_rod",max:1,category:"attack",requires_type:"projectile",folder:"effect",name:{italic:0b,color:"yellow",text:"Chain"}}
data modify storage test: asset.magic.effects append value {id:"shield",label:"シールド",color:"white",icon:"\uE0AD",kind:"effect",item:"shield",max:2,category:"support",folder:"effect",name:{italic:0b,color:"white",text:"Shield"}}
# 蘇生: 範囲と組み合わせたときだけ使える(倒れた味方を起こす。自分にかけても意味が無いため)
data modify storage test: asset.magic.effects append value {id:"revive",label:"蘇生",color:"green",icon:"\uE0A2",kind:"effect",item:"totem_of_undying",max:2,category:"support",requires_type:"aoe",folder:"effect",name:{italic:0b,color:"green",text:"Revival"}}
data modify storage test: asset.magic.effects append value {id:"blast",label:"爆風",color:"white",icon:"\uE0A3",kind:"effect",item:"wind_charge",max:1,category:"attack",requires_type:"aoe",battle:0b,folder:"effect",name:{italic:0b,color:"white",text:"Blast"}}
data modify storage test: asset.magic.effects append value {id:"range",label:"範囲拡大",color:"light_purple",icon:"\uE0A4",kind:"effect",item:"ender_pearl",max:4,category:"modifier",folder:"status"}

# バフ/デバフを付与する効果。付与されるもの自体の内容はバフ側のレジストリ(test:init/asset/buff/buffs)にある
data modify storage test: asset.magic.effects append value {id:"atk_up",label:"攻撃力上昇",color:"gold",icon:"\uE0A5",kind:"effect",item:"blaze_rod",max:4,category:"support",folder:"effect",name:{italic:0b,color:"gold",text:"Might"}}
data modify storage test: asset.magic.effects append value {id:"poison",label:"毒",color:"dark_green",icon:"\uE0A6",kind:"effect",item:"spider_eye",max:4,category:"attack",folder:"effect",name:{italic:0b,color:"dark_green",text:"Venom"}}
# 移動系バフ: ネイティブの属性修飾子を使うためリアルタイム専用(ターン制の戦闘に出ない)
data modify storage test: asset.magic.effects append value {id:"speed_up",label:"加速",color:"aqua",icon:"\uE0A7",kind:"effect",item:"sugar",max:4,category:"support",battle:0b,folder:"effect",name:{italic:0b,color:"aqua",text:"Swift"}}
data modify storage test: asset.magic.effects append value {id:"jump_up",label:"跳躍",color:"green",icon:"\uE0A8",kind:"effect",item:"rabbit_foot",max:4,category:"support",battle:0b,folder:"effect",name:{italic:0b,color:"green",text:"Leap"}}
data modify storage test: asset.magic.effects append value {id:"dash",label:"ダッシュ",color:"aqua",icon:"\uE0A9",kind:"effect",item:"phantom_membrane",max:2,category:"support",requires_type:"self",battle:0b,folder:"effect",name:{italic:0b,color:"aqua",text:"Dash"}}
