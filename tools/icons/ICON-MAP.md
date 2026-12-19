# アイコンの対応表(配布マップ「test」)

リソースパックのフォントに入れたアイコンと、文字コードの対応です。

- 絵の元は `tools/icons/icons.json` です(書き方は `tools/icons/icon-data.js` の先頭)。`node tools/icons/build.cjs` で `resourcepack/` の画像とフォントを作ります(画像とフォントは手で直さない)。
- データパックでは、SNBT の文字列の中に `""` の形で書きます(26.4 で読めることを確かめ済み)。
- リソースパックが無いと、アイコンはすべて豆腐(四角)になります。

## 1. 決めたこと

| 項目 | 決定 |
|---|---|
| 画風・大きさ | バニラ準拠のドット絵。高さ8(`height: 8`, `ascent: 7`。バニラの `ascii.png` と同じ) |
| 色 | 白一色。テキストの `color` で染める |
| 耐性 | 属性と分ける。線の盾の中に属性の印。防御力は塗りつぶした盾 |
| バフ・デバフ | バフ = 線の枠の中に絵。デバフ = 塗りつぶした板から絵を抜く |
| 魔法の要素 | 種類を枠の形で分ける。形 = 角を落とした線の枠、修飾 = 角括弧、つなぎ = 右向きの塗りつぶした札から絵を抜く、効果 = 枠なし |
| 割り当て先 | `minecraft:default` に足す。同じ内容の専用フォント `test:icon` も同梱 |

同じ記号の使い回しはしません。ただし意味が同じものは同じ文字を使います(魔法の効果の 火炎〜大地 は属性の文字、回復 は U+E077)。

## 2. 対応表

「使っている所」はデータパックの中で書いている場所です。

### ステータス(U+E000〜U+E00F、送り幅8)

使っている所: スプレッドシート「ステータス」タブの「アイコン」列(`` と書く)→ `loot.table.stat_display`

| 文字コード | type | 名前 | 色 | 絵 |
|---|---|---|---|---|
| U+E000 | `atk_m, atk_add` | 攻撃力 | red | 剣 |
| U+E001 | `def_m, def_add` | 防御力 | blue | 塗りつぶした盾 |
| U+E002 | `hp_max_m, hp_max_add` | HP | green | ハート |
| U+E003 | `mp_max_m, mp_max_add` | MP | aqua | 魔力の玉 |
| U+E004 | `mp_regene_m` | MP回復効率 | aqua | 魔力の玉+上向きの矢印 |
| U+E005 | `crit_rate_add` | 会心率 | yellow | 照準 |
| U+E006 | `crit_damage_add` | 会心ダメージ | gold | 炸裂 |
| U+E007 | `effect_damage_add` | 神秘 | light_purple | 三日月と星 |
| U+E008 | `magic_efficiency_add` | 魔導掌握 | aqua | 巻物 |

### 耐性(U+E010〜U+E01F、送り幅8)

使っている所: 同上(`fire_resist_add` などの行)

| 文字コード | type | 名前 | 色 | 絵 |
|---|---|---|---|---|
| U+E010 | `physics_resist_add` | 物理耐性 | white | 交差した武器 |
| U+E011 | `fire_resist_add` | 火耐性 | red | 炎 |
| U+E012 | `water_resist_add` | 水耐性 | blue | しずく |
| U+E013 | `wood_resist_add` | 木耐性 | green | 木 |
| U+E014 | `metal_resist_add` | 金耐性 | gray | 金床 |
| U+E015 | `earth_resist_add` | 土耐性 | gold | ブロック |

### 属性(U+E020〜U+E02F、送り幅8)

使っている所: `init/set_table.mcfunction` の `loot.table.element_display`。火〜土は魔法の効果(`init/asset/magic/effects`)でも使う

| 文字コード | elem | 名前 | 色 | 絵 |
|---|---|---|---|---|
| U+E020 | `physics` | 物理 | white | 交差した剣(攻撃力の剣1本と区別) |
| U+E021 | `fire` | 火 / 火炎 | red | 炎 |
| U+E022 | `water` | 水 / 水流 | blue | しずく |
| U+E023 | `wood` | 木 / 樹木 | green | 木 |
| U+E024 | `metal` | 金 / 金属 | gray | 金床 |
| U+E025 | `earth` | 土 / 大地 | gold | ブロック |

### バフ(U+E030〜U+E04F)・デバフ(U+E050〜U+E06F)、送り幅10

使っている所: `init/asset/buff/buffs.mcfunction` の `icon.text`。先頭の空白を残す(`" "`)。HPバーにそのまま連結しているため

| 文字コード | id | 名前 | 色 | 絵 |
|---|---|---|---|---|
| U+E030 | `atk_up` | 攻撃力上昇 | gold | 上向きの矢印 |
| U+E031 | `speed_up` | 加速 | aqua | 早送り |
| U+E032 | `jump_up` | 跳躍 | green | 地面から上へ |
| U+E033 | `guard` | 防御 | aqua | 盾 |
| U+E050 | `poison` | 毒 | dark_green | どくろ |
| U+E050 | `venom` | 猛毒 | dark_purple | どくろ(毒と同じ絵を色だけ変える) |

### 説明文の見出し(U+E070〜U+E07F、送り幅8)

| 文字コード | 用途 | 色 | 使っている所 | 絵 |
|---|---|---|---|---|
| U+E070 | 射程 | white | `item/weapon/lore/section_performance` | 矢 |
| U+E071 | 魔法ダメージ | light_purple | `item/weapon/lore/section_performance` | 杖と光 |
| U+E072 | 範囲攻撃 | gold | `item/weapon/lore/special_aoe`、`special_actions_loop` | 広がる波(扇) |
| U+E073 | セット効果 | gold | `item/weapon/lore/set_desc_loop` | 4つそろった部位 |
| U+E074 | 自動発動 | light_purple | `item/weapon/lore/section_proc` | 回る矢印 |
| U+E075 | アクセサリーの注記 | aqua | `item/weapon/lore/accessory_note` | 宝石 |
| U+E076 | ツルハシのランク | gray | `item/pickaxe/lore` | ツルハシ |
| U+E077 | 回復・蘇生 | green | `consumable/lore/heal`、`revive`、魔法の効果「回復」 | 十字 |
| U+E078 | 使うと付くバフ | gold | `consumable/lore/self_buff` | 上向きの矢印 |

### その他(U+E080〜U+E08F、送り幅8)

まだどこにも使っていません。

| 文字コード | 用途 | 色(目安) | 絵 |
|---|---|---|---|
| U+E080 | お金(G) | gold | コイン |
| U+E081 | 経験値 | green | 星 |
| U+E082 | レベル | yellow | 階級章 |
| U+E083 | クエスト(進行中) | yellow | !の標識 |
| U+E084 | クエスト(完了) | green | チェック |
| U+E085 | 研究の知識 | aqua | 虫めがね |

### 魔法の要素(U+E090〜U+E0AF)

使っている所: `init/asset/magic/types`・`effects` の `icon`(魔法台のボタンと、並べた要素の行)、`asset.magic.kinds` の `icon`(絞り込みボタン)。色は要素の `color`

| 文字コード | 名前 | 種類 | 送り幅 | 絵 |
|---|---|---|---|---|
| U+E090 | 形(種類) | | 10 | 角を落とした枠だけ |
| U+E091 | 修飾(種類) | | 10 | 角括弧だけ |
| U+E092 | つなぎ(種類) | | 10 | 右向きの札だけ |
| U+E093 | 効果(種類) | | 8 | 4方向の光 |
| U+E094 | 自己 | 形 | 10 | 人 |
| U+E095 | 投射 | 形 | 10 | 右向きの矢印 |
| U+E096 | 範囲 | 形 | 10 | 輪 |
| U+E097 | 設置 | 形 | 10 | 台に立つ柱 |
| U+E098 | 継続 | 修飾 | 10 | 2本の波 |
| U+E099 | 追尾 | 修飾 | 10 | 曲がって上がる矢印 |
| U+E09A | 着弾で | つなぎ | 10 | 地面に刺さる矢印 |
| U+E09B | 再使用で | つなぎ | 10 | 回る矢印 |
| U+E09C | 接触で | つなぎ | 10 | 感知の範囲 |
| U+E09D | 時間で | つなぎ | 10 | 砂時計 |
| U+E09E | 一定間隔 | つなぎ | 10 | 3本の縦線 |
| U+E0A0 | 威力上昇 | 効果 | 8 | 上向きの剣 |
| U+E0A1 | 重力 | 効果 | 8 | 地面へ下りる矢印 |
| U+E0A2 | 蘇生 | 効果 | 8 | 十字の入ったハート |
| U+E0A3 | 爆風 | 効果 | 8 | 外へ広がる角 |
| U+E0A4 | 範囲拡大 | 効果 | 8 | 4方向の矢印 |
| U+E0A5 | 攻撃力上昇 | 効果 | 8 | 2段の上向きの矢印 |
| U+E0A6 | 毒 | 効果 | 8 | どくろ |
| U+E0A7 | 加速 | 効果 | 8 | 早送り |
| U+E0A8 | 跳躍 | 効果 | 8 | 地面から上へ |
| U+E0A9 | ダッシュ | 効果 | 8 | 速さの線と矢印 |
| U+E0AA | HP威力上昇 | 効果 | 8 | 上向きの矢印とハート |
| U+E0AB | MP威力上昇 | 効果 | 8 | 上向きの矢印としずく |
| U+E0AC | 防御威力上昇 | 効果 | 8 | 上向きの矢印と盾 |
| U+E0AD | シールド | 効果 | 8 | 盾の輪郭 |
| U+E0AE | 連鎖 | 修飾 | 8 | 跳ねる稲妻 |

火炎・水流・樹木・金属・大地は属性の U+E021〜U+E025、回復は U+E077 です。

U+E0F0〜E0F5 は見えない空白です。順に 1・2・4・8・16・32 ドット空けます(本文の列をそろえる用)。U+E0F8〜E0FE は逆に 1・2・4・8・16・32・64 ドット左へ戻します。

U+E100〜E103 は魔法台の要素のボタンの枠です(大きさは icons.json の `plate`、今は 16×12 で文字の行から上下に2ドットはみ出す)。形・修飾・つなぎ・効果の順です。本文の押せる文字で、枠の上にアイコンを重ねます(並べ方は `tools/icons/icon-data.js` の `plate`)。名前はカーソルを乗せたときの説明に出します。行を続けると上下の枠が重なるので、行の間に空の行を入れます(数は枠の高さで決まります)。

## 3. 書くときの注意

1. **ステータスの表は自動生成**です。`init/asset/generated/stats.mcfunction` を直接直さず、スプレッドシートの「アイコン」列に `` と書いて `tools/datasheet/generate.ps1` で作り直します(`Esc-Icon` が `\uXXXX` をそのまま残します)。
2. **`.mcfunction` に直接書く所**は `""` のように書きます。文字そのものを貼ってもかまいませんが、エディターでは見えません。
3. **アイコンの後ろの空白**: 説明文の見出しは `" "` のように後ろに空白を1つ入れています。
4. **色は `color` で付けます**。画像は白一色です。
5. 送り幅がそろえてあります。説明文で行ごとに名前の位置がずれません。

## 4. リソースパックの構成

```
resourcepack/                            リポジトリの中(build.cjs が作る)
├─ pack.mcmeta                           min_format 97(26.3)〜 max_format 104(26.4)
└─ assets/
   ├─ minecraft/font/default.json        minecraft:default にアイコンを足す
   └─ test/
      ├─ font/icon.json                  専用フォント test:icon(中身は同じ)
      └─ textures/font/icons.png         アイコンの画像(1マス 10×8、横16マス)
```

- 手元のゲームへは `node tools/icons/build.cjs --install` で写します(`versions/1.20.5/resourcepacks/resources` を丸ごと置き換えます)。
- 配るときは、`resourcepack/` の中身を zip にして、ワールドのフォルダに `resources.zip` という名前で入れます。サーバーなら `server.properties` の `resource-pack` で配ります。
- 26.4 のリソースパックの版は 104 です(`26.4.jar` の `version.json` の `resource_major`)。
- フォントの JSON の書き方は、バニラの `assets/minecraft/font/include/default.json`(`bitmap` のプロバイダー)に合わせています。
- `minecraft:default` と私用領域(U+E000〜)が他のリソースパックと重なる場合は、`assets/minecraft/font/default.json` を消して、テキストに `font:"test:icon"` を付ける形に切り替えられます(文字コードは同じ)。
- 使っていないマスは `\u0000`(未割り当て)です。割り当てていない文字コードを使うと豆腐になるので、書き間違いに気付けます。

## 5. アイコンを足す・直す

`node tools/dialog-mock/serve.cjs` で開くツールの「アイコン」で描いて保存します(`icons.json` に書き、`build.cjs --install` まで動きます)。手で直すときは `tools/icons/icons.json` に1行足して `node tools/icons/build.cjs` を実行します。`--preview <png>` を付けると確認用の拡大画像も作ります。大きさ・送り幅・文字コードの重なり・同じ絵の重なりは `build.cjs` が検査します。

| 種類 | 文字コード | 大きさ | 決まり |
|---|---|---|---|
| ステータス・耐性・属性・見出し・その他・魔法の効果 | U+E000〜E02F、E070〜E08F、E093、E0A0〜 | 幅7×高さ8まで | 左端と右端の列を必ず使う(`kind: 'w7'`) |
| バフ・デバフ | U+E030〜E06F | 幅9×高さ8 | 枠ごと描く(`kind: 'w9'`) |
| 魔法の形 | U+E094〜 | 幅9×高さ8 | 枠 `form` に 幅5×高さ4 までの絵を入れる |
| 魔法の修飾 | U+E098〜 | 幅9×高さ8 | 枠 `mod` の角括弧に 幅5×高さ6 までの絵を入れる |
| 魔法のつなぎ | U+E09A〜 | 幅9×高さ8 | 枠 `link` の札から 幅5×高さ6 までの絵を抜く |

## HUD のフォント(`test:hud`)

`tools/icons/hud.json` と `tools/icons/hud.cjs` から作ります。ほかのフォントとは別なので、文字コードが重なっても構いません。色は絵に描いてあり、テキストの `color` は置き場所に使います(CLAUDE.md の HUD を参照)。

| 文字コード | 中身 | 大きさ |
|---|---|---|
| U+E000〜E04F | 赤のゲージ(塗り 0〜79) | 81×9 |
| U+E100〜E14F | 青のゲージ(塗り 0〜79) | 81×9 |
| U+E800〜E80D | 数字 0〜9、`,` `.` `/` `-` | 4×6 |
| U+E900 | 反動のアイコン | 8×8 |
| U+EA00〜EA50 | シールドの枠(EA01〜EA4F は上下の長さ、EA50 は閉じた枠。EA00 は使わない) | 85×13 |
| U+F001 / F002 / F003 / F004 | 戻る空白(−82 / −5 / −9 / −86。ゲージ / 数字 / アイコン / 枠の送り幅) | |
