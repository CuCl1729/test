#> test:init/asset/magic/types
# 魔法台での要素の種類。要素の一覧(asset.magic.types / effects)は「魔法の要素」タブ(init/asset/magic/generated/elements)
# @within function test:init/asset/

# 要素の種類(タイプ・効果の kind)。魔法台はこの順に並べ、この単位で絞り込む。アイコンの枠の形もこれに対応する
data modify storage test: asset.magic.kinds set value [{id:"form",label:"形",icon:"\uE090",desc:"魔法の届け方"},{id:"mod",label:"修飾",icon:"\uE091",desc:"形に重ねて働きを変える"},{id:"link",label:"つなぎ",icon:"\uE092",desc:"ここで段が切れ、後ろが次の段になる"},{id:"effect",label:"効果",icon:"\uE093",desc:"当たった相手や自分に起きること"}]
