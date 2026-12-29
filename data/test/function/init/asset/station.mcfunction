#> test:init/asset/station
# ステーション(樽のGUI)のレジストリ。設置・飾り・モード切り替え・ボタンの検知は test:station/ が共通で行い、
# 各モードの中身(作る・強化する・魔法を組み立てる…)だけを各機能のフォルダに置く。
#
# asset.station.<id> = {name, color, icon, breakable?:1b, modes:[{id, label, icon, craft?, main?, enter?}]}
#   name/color/icon: 頭上の名前・色・目印のアイテム(GUIの題名は「name [モードのlabel]」)
#   breakable:       樽を壊すとスポーンエッグで返す(無ければ壊しても置き直す)
#   modes:           2つ以上あれば、スロット20のボタンで順に切り替える
#     label/icon:    モード名と、切り替えボタンに出すアイコン
#     craft:         ボタン型。スロット26の緑ガラスを取るとこの関数を呼ぶ
#     main:          独自の画面。毎tickこの関数を呼ぶ
#     enter:         モードに入ったときに画面を作る関数(任意)
#     keep:          プレイヤーが物を置くスロット {s<番号>:1b,…}(任意)。それ以外の空きスロットは薄灰色の板ガラスで埋める
#                    (test:station/fill_empty。切り替えボタン20・作るボタン26は自動で除く)。新しいモードも必ず書く
# 関数はすべて test: を省いたパスで書く
# @within function test:init/asset/

data modify storage test: asset.station set value {}

data modify storage test: asset.station.smithy set value {name:"工房",color:"gold",icon:"anvil",modes:[\
  {id:"weapon",label:"武器",icon:"iron_sword",craft:"craft/weapon/forge/craft",keep:{s9:1b,s10:1b}},\
  {id:"armor",label:"防具",icon:"iron_chestplate",craft:"craft/equip/craft",keep:{s9:1b,s10:1b}}\
]}

data modify storage test: asset.station.enhance set value {name:"強化台",color:"red",icon:"blast_furnace",modes:[\
  {id:"upgrade",label:"強化",icon:"experience_bottle",craft:"craft/weapon/upgrade/craft",keep:{s9:1b,s10:1b}},\
  {id:"imbue",label:"付与",icon:"enchanting_table",craft:"craft/equip_magic/craft",keep:{s9:1b,s10:1b,s11:1b,s12:1b}}\
]}

data modify storage test: asset.station.magic set value {name:"魔法台",color:"light_purple",icon:"enchanted_book",breakable:1b,modes:[\
  {id:"craft",label:"作成",icon:"nether_star",main:"magic/table/tick",enter:"magic/table/enter",keep:{}}\
]}

# カスタムクラフター: 作業台のように 3×3 に材料を並べて作る(test:craft/custom/)。材料の枠と結果の枠を持つ専用の画面が要り、
# ほかのステーションの画面と合わないので、モードではなく別のステーションにしている。町に置くもの(壊せない)と、
# 工場でエッグから置くものがあるので breakable。材料の枠 3〜5・12〜14・21〜23、結果の枠 16
data modify storage test: asset.station.crafter set value {name:"カスタムクラフター",color:"aqua",icon:"crafting_table",breakable:1b,modes:[\
  {id:"craft",label:"作成",icon:"crafting_table",main:"craft/custom/main",enter:"craft/custom/enter",keep:{s3:1b,s4:1b,s5:1b,s12:1b,s13:1b,s14:1b,s21:1b,s22:1b,s23:1b,s16:1b}}\
]}

# エンチャント台: 武器か魔法アイテム(9)に、素材(10)とバニラの経験値レベルを払ってエンチャントを付ける(test:enchant/)。
# 置く物も画面も違うので、似た役割の強化台のモードにはせず別のステーションにした
data modify storage test: asset.station.enchant set value {name:"エンチャント台",color:"aqua",icon:"enchanting_table",modes:[\
  {id:"enchant",label:"付与",icon:"experience_bottle",craft:"enchant/craft",enter:"enchant/enter",keep:{s9:1b,s10:1b}}\
]}

# 鍛冶台: 武器(9)を素材1個(10)で改造する(test:smith/modify)/ 2本目の武器(10)と経験値で合成する(test:smith/fuse)。
# 工房が金床を使っているので見た目は鍛冶台。利用者の選択で別のステーションにした
data modify storage test: asset.station.smith set value {name:"鍛冶台",color:"gray",icon:"smithing_table",modes:[\
  {id:"modify",label:"改造",icon:"smithing_table",craft:"smith/modify",keep:{s9:1b,s10:1b}},\
  {id:"fuse",label:"合成",icon:"anvil",craft:"smith/fuse",enter:"smith/enter_fuse",keep:{s9:1b,s10:1b}}\
]}

# 分解台: 9〜17 に置いたアイテムを相にして、ボタンを押した人に足す(test:aspect/break/)
data modify storage test: asset.station.disassembler set value {name:"分解台",color:"green",icon:"grindstone",breakable:1b,modes:[\
  {id:"break",label:"分解",icon:"grindstone",craft:"aspect/break/craft",enter:"aspect/break/button",keep:{s9:1b,s10:1b,s11:1b,s12:1b,s13:1b,s14:1b,s15:1b,s16:1b,s17:1b}}\
]}

# デバッグメニューの「ステーション」欄に並べる順
data modify storage test: asset.station_ids set value ["smithy","enhance","magic","crafter","enchant","smith","disassembler"]
