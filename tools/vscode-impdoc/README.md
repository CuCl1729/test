# IMP-Doc Hover

データパックの `.mcfunction` に書いた IMP-Doc(`#>` で始まる見出しのコメント)と `#declare` を、VS Code で使えるようにする拡張機能です。
Spyglass(Data-pack Helper Plus)4.x は mcfunction の IMP-Doc も `#declare` も読まないので、その分を補います。

## できること

関数の名前(`function ns:path`)について:

- **ホバー**: 名前にマウスを乗せると、その関数の説明を出します。説明の Markdown(**太字**、`コード` など)はそのまま表示し、`@within` などの行は文字のまま出します。関数タグ(`#ns:tag`)は中身の一覧を出します。
- **定義へ移動**: Ctrl+クリックで、その関数やタグのファイルを開きます。
- **候補の絞り込み**: Spyglass が出す関数の名前の候補から、`@within` や `@private` で呼べない物を外します(下の「Spyglass の候補を絞る仕組み」)。
- **警告**: `@within` の外や、`@private` の関数を外から呼んでいる所に、黄色の波線を引きます。
- **名前の変更**: F2 で、ファイルを移し、見出し・呼び出し・`@within`・関数タグや進捗の JSON の名前をまとめて書き換えます。

`#declare` した名前について:

- **候補**: 名前が来る場所で、その種類の宣言した名前を候補に出します。`@within` などで使えない所では出しません。
- **ホバー・定義へ移動**: 宣言の説明を出し、Ctrl+クリックで `#declare` の行へ移ります。
- **使っている所を探す**: 右クリックの「すべての参照を検索」(Shift+F12)で一覧を出します。
- **警告**: 使えない所で使っていると、黄色の波線を引きます。
- **名前の変更**: F2 で、`#declare` の行と使っている所をまとめて書き換えます。必ずプレビューを出し、確かめてから適用します。

## 入れ方

1. 受け取った `impdoc-hover.vsix` を保存します。
2. VS Code の「拡張機能」画面を開き、右上の「…」から「VSIX からのインストール」を選びます。
3. 保存した `.vsix` を選び、VS Code を再読み込みします。

更新は自動では届きません。新しい `.vsix` を受け取ったら、同じ手順で入れ直してください。

## 対応する書き方

```mcfunction
#> ns:path/to/function
# 説明。**太字** や `コード` も書ける
# @within function ns:caller
#   function ns:other/**

#> 計算に使う一時的なスコア
# @within function ns:calc/**
    #declare score_holder $a
    #declare objective ns.tmp

#> どこからでも使うタグ
#declare tag ns.alive
```

- アクセスの指定は `@public`、`@api`、`@within`、`@private`、`@internal` を読みます。何も書かなければ、どこからでも使えます。
- `@within` の名前には `*`(1階層)、`**`(何でも)、`?`(1文字)が使えます。
- 関数の説明は、ファイルの先頭から `#` で始まる行が続くあいだ(次の `#>` や `#declare` の手前まで)です。
- `#declare` の説明は、すぐ上の `#>` のまとまりです。2文字以上字下げした `#declare` は同じ説明を共有します。字下げしない `#declare` は、1つで説明を使い切ります。1行目の `#> ns:path` は関数の説明なので、宣言の説明にはなりません。
- `@private` の宣言は、宣言したファイルの中だけで使えます。
- `#define` は `#declare` と同じに扱います。

### 名前の場所が分かる種類

候補・参照・警告・名前の変更は、次の種類の、次の場所で働きます。

| 種類 | 場所 |
|---|---|
| `tag` | `tag <対象> add/remove`、セレクターの `tag=` |
| `objective` | `scoreboard objectives`、`scoreboard players`、`execute ... score`、`trigger`、セレクターの `scores={}` |
| `score_holder` | `scoreboard players`、`execute ... score` |
| `storage` | `storage` の次(`data`、`execute store`、`function ... with` など) |
| `team` | `team add/remove/empty/join/modify`、セレクターの `team=` |
| `bossbar` | `bossbar add/get/remove/set`、`execute store ... bossbar` |

ほかの種類(`entity` など)も読み込みますが、名前の場所が分からないので、候補・参照・警告・名前の変更は働きません。NBT の中(`Tags:["…"]` など)や JSON の中の名前も見ません。マクロで組み立てる名前(`$(x)` を含む物)も見ません。

## 名前の変更の注意

- 複数のファイルを書き換えます。**git などで元に戻せる状態で使ってください。** 関数の名前は、F2 で名前を入れたあと Shift+Enter を押すと、適用の前に変更のプレビューを見られます。`#declare` の名前は、いつもプレビューを出します。
- 次の所は書き換えず、出力パネルの「IMP-Doc」に一覧を出します。手で確かめてください。
  - 自動生成のファイル(下の設定)
  - 引用符の中の名前(関数は名前空間なしの `"path/to/function"`、宣言は `"name"`)
  - マクロで途中まで組み立てる呼び出し(`function ns:path/$(x)`)

## 設定

| 設定 | 既定 | 内容 |
|---|---|---|
| `impdoc.generatedMarker` | `# 自動生成` | 1行目か2行目がこの文字で始まるファイルを、名前の変更で書き換えません。空にすると見分けません。 |

## Spyglass の候補を絞る仕組み

VS Code は、拡張機能ごとに別の `vscode` の部品を渡します。この拡張機能は、Spyglass に渡される部品を VS Code の中の仕組みから取り出し、Spyglass が候補を出す所を包んで、呼べない関数を外します。

- **VS Code の公開された使い方ではありません。** VS Code や Spyglass の更新で、黙って効かなくなることがあります。そのときも Spyglass の候補がそのまま出るだけで、壊れはしません。警告の波線は今までどおり出ます。
- 効いているかは、出力パネルの「IMP-Doc」で分かります。「Spyglass の候補を IMP-Doc の公開範囲で絞る: 有効」と出ていれば効いています。
- Spyglass が先に動き出すと、絞れないことがあります。そのときは出力パネルにそう出るので、ウィンドウを再読み込みしてください。
- この仕組みは候補を減らすだけで、ファイルを読み書きしたり、外に何かを送ったりはしません。

## ほかの拡張機能と一緒に使うとき

- `.mcfunction` の言語はこの拡張機能でも登録するので、単体でも動きます。色付けはしないので、色付けには Spyglass などを入れてください。
- Spyglass と一緒だと、Ctrl+クリックの行き先が2つ出ることがあります。害はありません。
- Spyglass が将来 IMP-Doc に対応したら、ホバーが2重に出ます。そのときはこの拡張機能を外してください。

## ライセンス

MIT(`LICENSE` を見てください)。
