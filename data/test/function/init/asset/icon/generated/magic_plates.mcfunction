#> test:init/asset/icon/generated/magic_plates
# 自動生成: tools/icons/build.cjs。直接編集しない(tools/icons/icons.json か魔法の登録を直して node tools/icons/build.cjs)
# 魔法台の要素のボタン(本文の押せる文字。種類の形の枠にアイコンを重ねる)。plate.<要素> = {frame, icon, w, adv}
#   frame は枠と、アイコンの位置まで戻る空白(灰色で出す)。icon はアイコンと次のボタンまでの空白(要素の色で出す)
#   w はボタンの送り幅、adv はアイコンの送り幅。plate_break はボタンの行の区切り(枠が重ならないよう空の行を挟む)
#   pad[n] は n ドット進む空白(0〜64。並べた要素の列を揃える)
# @within function test:init/asset/

data modify storage test: asset.magic.plate set value {}
data modify storage test: asset.magic.plate_break set value "\n\n"
data modify storage test: asset.magic.pad set value [{text:""},{text:"\uE0F0"},{text:"\uE0F1"},{text:"\uE0F1\uE0F0"},{text:"\uE0F2"},{text:"\uE0F2\uE0F0"},{text:"\uE0F2\uE0F1"},{text:"\uE0F2\uE0F1\uE0F0"},{text:"\uE0F3"},{text:"\uE0F3\uE0F0"},{text:"\uE0F3\uE0F1"},{text:"\uE0F3\uE0F1\uE0F0"},{text:"\uE0F3\uE0F2"},{text:"\uE0F3\uE0F2\uE0F0"},{text:"\uE0F3\uE0F2\uE0F1"},{text:"\uE0F3\uE0F2\uE0F1\uE0F0"},{text:"\uE0F4"},{text:"\uE0F4\uE0F0"},{text:"\uE0F4\uE0F1"},{text:"\uE0F4\uE0F1\uE0F0"},{text:"\uE0F4\uE0F2"},{text:"\uE0F4\uE0F2\uE0F0"},{text:"\uE0F4\uE0F2\uE0F1"},{text:"\uE0F4\uE0F2\uE0F1\uE0F0"},{text:"\uE0F4\uE0F3"},{text:"\uE0F4\uE0F3\uE0F0"},{text:"\uE0F4\uE0F3\uE0F1"},{text:"\uE0F4\uE0F3\uE0F1\uE0F0"},{text:"\uE0F4\uE0F3\uE0F2"},{text:"\uE0F4\uE0F3\uE0F2\uE0F0"},{text:"\uE0F4\uE0F3\uE0F2\uE0F1"},{text:"\uE0F4\uE0F3\uE0F2\uE0F1\uE0F0"},{text:"\uE0F5"},{text:"\uE0F5\uE0F0"},{text:"\uE0F5\uE0F1"},{text:"\uE0F5\uE0F1\uE0F0"},{text:"\uE0F5\uE0F2"},{text:"\uE0F5\uE0F2\uE0F0"},{text:"\uE0F5\uE0F2\uE0F1"},{text:"\uE0F5\uE0F2\uE0F1\uE0F0"},{text:"\uE0F5\uE0F3"},{text:"\uE0F5\uE0F3\uE0F0"},{text:"\uE0F5\uE0F3\uE0F1"},{text:"\uE0F5\uE0F3\uE0F1\uE0F0"},{text:"\uE0F5\uE0F3\uE0F2"},{text:"\uE0F5\uE0F3\uE0F2\uE0F0"},{text:"\uE0F5\uE0F3\uE0F2\uE0F1"},{text:"\uE0F5\uE0F3\uE0F2\uE0F1\uE0F0"},{text:"\uE0F5\uE0F4"},{text:"\uE0F5\uE0F4\uE0F0"},{text:"\uE0F5\uE0F4\uE0F1"},{text:"\uE0F5\uE0F4\uE0F1\uE0F0"},{text:"\uE0F5\uE0F4\uE0F2"},{text:"\uE0F5\uE0F4\uE0F2\uE0F0"},{text:"\uE0F5\uE0F4\uE0F2\uE0F1"},{text:"\uE0F5\uE0F4\uE0F2\uE0F1\uE0F0"},{text:"\uE0F5\uE0F4\uE0F3"},{text:"\uE0F5\uE0F4\uE0F3\uE0F0"},{text:"\uE0F5\uE0F4\uE0F3\uE0F1"},{text:"\uE0F5\uE0F4\uE0F3\uE0F1\uE0F0"},{text:"\uE0F5\uE0F4\uE0F3\uE0F2"},{text:"\uE0F5\uE0F4\uE0F3\uE0F2\uE0F0"},{text:"\uE0F5\uE0F4\uE0F3\uE0F2\uE0F1"},{text:"\uE0F5\uE0F4\uE0F3\uE0F2\uE0F1\uE0F0"},{text:"\uE0F5\uE0F5"}]
data modify storage test: asset.magic.plate.self set value {frame:"\uE100\uE0FB\uE0FA\uE0F9",icon:"\uE094\uE0F2\uE0F1",w:20,adv:10}
data modify storage test: asset.magic.plate.projectile set value {frame:"\uE100\uE0FB\uE0FA\uE0F9",icon:"\uE095\uE0F2\uE0F1",w:20,adv:10}
data modify storage test: asset.magic.plate.aoe set value {frame:"\uE100\uE0FB\uE0FA\uE0F9",icon:"\uE096\uE0F2\uE0F1",w:20,adv:10}
data modify storage test: asset.magic.plate.place set value {frame:"\uE100\uE0FB\uE0FA\uE0F9",icon:"\uE097\uE0F2\uE0F1",w:20,adv:10}
data modify storage test: asset.magic.plate.on_land set value {frame:"\uE102\uE0FB\uE0FA\uE0F9",icon:"\uE09A\uE0F2\uE0F1",w:19,adv:10}
data modify storage test: asset.magic.plate.on_recast set value {frame:"\uE102\uE0FB\uE0FA\uE0F9",icon:"\uE09B\uE0F2\uE0F1",w:19,adv:10}
data modify storage test: asset.magic.plate.on_touch set value {frame:"\uE102\uE0FB\uE0FA\uE0F9",icon:"\uE09C\uE0F2\uE0F1",w:19,adv:10}
data modify storage test: asset.magic.plate.on_timer set value {frame:"\uE102\uE0FB\uE0FA\uE0F9",icon:"\uE09D\uE0F2\uE0F1",w:19,adv:10}
data modify storage test: asset.magic.plate.continuous set value {frame:"\uE101\uE0FB\uE0FA\uE0F8",icon:"\uE098\uE0F2\uE0F0",w:18,adv:10}
data modify storage test: asset.magic.plate.homing set value {frame:"\uE101\uE0FB\uE0FA\uE0F8",icon:"\uE099\uE0F2\uE0F0",w:18,adv:10}
data modify storage test: asset.magic.plate.periodic set value {frame:"\uE102\uE0FB\uE0FA\uE0F9",icon:"\uE09E\uE0F2\uE0F1",w:19,adv:10}
data modify storage test: asset.magic.plate.fire set value {frame:"\uE103\uE0FB\uE0F9\uE0F8",icon:"\uE021\uE0F2\uE0F0",w:16,adv:8}
data modify storage test: asset.magic.plate.water set value {frame:"\uE103\uE0FB\uE0F9\uE0F8",icon:"\uE022\uE0F2\uE0F0",w:16,adv:8}
data modify storage test: asset.magic.plate.wood set value {frame:"\uE103\uE0FB\uE0F9\uE0F8",icon:"\uE023\uE0F2\uE0F0",w:16,adv:8}
data modify storage test: asset.magic.plate.metal set value {frame:"\uE103\uE0FB\uE0F9\uE0F8",icon:"\uE024\uE0F2\uE0F0",w:16,adv:8}
data modify storage test: asset.magic.plate.earth set value {frame:"\uE103\uE0FB\uE0F9\uE0F8",icon:"\uE025\uE0F2\uE0F0",w:16,adv:8}
data modify storage test: asset.magic.plate.atk set value {frame:"\uE103\uE0FB\uE0F9\uE0F8",icon:"\uE0A0\uE0F2\uE0F0",w:16,adv:8}
data modify storage test: asset.magic.plate.atk_hp set value {frame:"\uE103\uE0FB\uE0F9\uE0F8",icon:"\uE0AA\uE0F2\uE0F0",w:16,adv:8}
data modify storage test: asset.magic.plate.atk_mp set value {frame:"\uE103\uE0FB\uE0F9\uE0F8",icon:"\uE0AB\uE0F2\uE0F0",w:16,adv:8}
data modify storage test: asset.magic.plate.atk_def set value {frame:"\uE103\uE0FB\uE0F9\uE0F8",icon:"\uE0AC\uE0F2\uE0F0",w:16,adv:8}
data modify storage test: asset.magic.plate.gravity set value {frame:"\uE103\uE0FB\uE0F9\uE0F8",icon:"\uE0A1\uE0F2\uE0F0",w:16,adv:8}
data modify storage test: asset.magic.plate.heal set value {frame:"\uE103\uE0FB\uE0F9\uE0F8",icon:"\uE077\uE0F2\uE0F0",w:16,adv:8}
data modify storage test: asset.magic.plate.arc set value {frame:"\uE101\uE0FB\uE0FA\uE0F8",icon:"\uE0AE\uE0F2\uE0F0",w:18,adv:10}
data modify storage test: asset.magic.plate.shield set value {frame:"\uE103\uE0FB\uE0F9\uE0F8",icon:"\uE0AD\uE0F2\uE0F0",w:16,adv:8}
data modify storage test: asset.magic.plate.revive set value {frame:"\uE103\uE0FB\uE0F9\uE0F8",icon:"\uE0A2\uE0F2\uE0F0",w:16,adv:8}
data modify storage test: asset.magic.plate.blast set value {frame:"\uE103\uE0FB\uE0F9\uE0F8",icon:"\uE0A3\uE0F2\uE0F0",w:16,adv:8}
data modify storage test: asset.magic.plate.range set value {frame:"\uE103\uE0FB\uE0F9\uE0F8",icon:"\uE0A4\uE0F2\uE0F0",w:16,adv:8}
data modify storage test: asset.magic.plate.atk_up set value {frame:"\uE103\uE0FB\uE0F9\uE0F8",icon:"\uE0A5\uE0F2\uE0F0",w:16,adv:8}
data modify storage test: asset.magic.plate.poison set value {frame:"\uE103\uE0FB\uE0F9\uE0F8",icon:"\uE0A6\uE0F2\uE0F0",w:16,adv:8}
data modify storage test: asset.magic.plate.speed_up set value {frame:"\uE103\uE0FB\uE0F9\uE0F8",icon:"\uE0A7\uE0F2\uE0F0",w:16,adv:8}
data modify storage test: asset.magic.plate.jump_up set value {frame:"\uE103\uE0FB\uE0F9\uE0F8",icon:"\uE0A8\uE0F2\uE0F0",w:16,adv:8}
data modify storage test: asset.magic.plate.dash set value {frame:"\uE103\uE0FB\uE0F9\uE0F8",icon:"\uE0A9\uE0F2\uE0F0",w:16,adv:8}
