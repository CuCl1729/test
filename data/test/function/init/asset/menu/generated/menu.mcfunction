#> test:init/asset/menu/generated/menu
# 自動生成: tools/datasheet/generate.ps1。直接編集しない(スプレッドシートを直して再生成する)
# メニューのボタン(スプレッドシートの「メニュー」タブ)。asset.menu[n-1] = {fn}: n 番目のボタン(/trigger test.ui.dialog set n)で呼ぶ関数。
# ボタンの名前と説明は data/test/dialog/menu.json(同じタブから毎回まるごと書き直す)
# @within function test:init/**

data modify storage test: asset.menu set value [{fn:"research/ui/list"},{fn:"job/ui/list"},{fn:"howto/ui/list"}]
