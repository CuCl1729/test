# 装備・武器の定義を、Googleスプレッドシート(またはtools/datasheet/data/*.csv)から .mcfunction に生成する。
# 使い方は tools/datasheet/README.md。
#   generate.cmd           … スプレッドシートから取得して生成する(config.json に各ファイルの sheet_id と各タブの gid が必要)
#   generate.cmd -Offline  … 取得せず、data/*.csv から生成する
# 検証で1つでも誤りがあれば、ファイルを1つも書き換えずに終える。

param([switch]$Offline)

$ErrorActionPreference = 'Stop'
$utf8 = New-Object System.Text.UTF8Encoding($false)
$utf8Bom = New-Object System.Text.UTF8Encoding($true)

$toolDir = $PSScriptRoot
$repoRoot = (Resolve-Path (Join-Path $toolDir '..\..')).Path
$fnRoot = Join-Path $repoRoot 'data\test\function'
$dataDir = Join-Path $toolDir 'data'

$Header = '# 自動生成: tools/datasheet/generate.ps1。直接編集しない(スプレッドシートを直して再生成する)'

# タブのキー(data/<キー>.csv、config.jsonのtabs.<キー>)と、スプレッドシート上のタブ名
$Tabs = [ordered]@{
  stats            = 'ステータス'
  items            = 'アイテム'
  tools            = '道具'
  drops            = 'ドロップ'
  weapons          = '武器'
  forge_recipes    = '鍛冶場レシピ'
  fusions          = '特殊合成'
  equipment        = '防具'
  sets             = 'シリーズ'
  set_effects      = '4部位効果'
  workshop_recipes = '防具工房レシピ'
  enemies          = '敵'
  enemy_moves      = '敵の技'
  enemy_gimmicks   = '敵のギミック'
  enemy_growth     = '敵のレベル成長'
  enemy_action_moves = '敵のアクション技'
  altars           = '祭壇'
  jobs             = '職業'
  job_skills       = '職業スキル'
  job_passive_effects = 'ユニークスキル効果'
  magic_elements   = '魔法の要素'
  magic_values     = '魔法の数値'
  combos           = '組み合わせ'
  action_recipes   = '魔法構成'
  special_material_effects = '特殊素材効果'
  enchants         = 'エンチャント'
  buff_values      = 'バフの数値'
  buff_effects     = 'バフ効果'
  player_base      = 'プレイヤー初期値'
  config           = '定数'
  mines            = '鉱山'
  veins            = '鉱脈'
  refine_main      = '精錬の主産物'
  refine_by        = '精錬の副産物'
  pre_by           = '前処理の副産物'
  fuels            = '燃料'
  casings          = '筐体'
  processes        = '加工'
  gathers          = '採取物'
  fishing_spots    = '釣り場'
  magic_crops      = '魔法作物'
  aspects          = '相'
  breakdowns       = '分解'
  scans            = '観測'
  researches       = '研究'
  recipes          = 'レシピ'
  npcs             = 'NPC'
  dialogues        = '会話'
  quests           = 'クエスト'
  quest_stages     = 'クエストの段階'
  shops            = '店'
  menu             = 'メニュー'
}

# 似た形のものをまとめたタブ。行は「種類」(kind の列)の値で、今までのタブ(to のキー)の行に振り分けてから検証・生成する。
#   cols = 今までのタブの見出し => まとめたタブの列。kinds が無いものは、ほかのどれにも当たらない種類を受ける。
#   その種類で使わない列に値があれば誤り。unique_id ならタブ全体で id が重なってはいけない
$Merged = [ordered]@{
  items = @{ kind = '種類'; unique_id = $true; rows = @(
    @{ kinds = @('素材', '触媒', '特殊', '型紙', 'エッセンス', 'セル'); to = 'materials'; cols = [ordered]@{ id = 'id'; 元アイテム = '見た目'; 名前 = '名前'; 種類 = '種類'; 部位 = '部位'; 改造 = '効果'; 改造params = 'params' } },
    @{ kinds = @('原石'); to = 'ores'; cols = [ordered]@{ id = 'id'; 名前 = '名前'; アイテム = '見た目' } },
    @{ kinds = @('ルーン'); to = 'runes'; cols = [ordered]@{ id = 'id'; 元アイテム = '見た目'; 名前 = '名前'; 能力 = '能力' } },
    @{ kinds = @('消耗品'); to = 'consumables'; cols = [ordered]@{ id = 'id'; 元アイテム = '見た目'; 名前 = '名前'; every = 'every'; 効果 = '効果'; params = 'params' } }
  ) }
  tools = @{ kind = '種類'; unique_id = $true; rows = @(
    @{ kinds = @('pickaxe'); to = 'pickaxes'; cols = [ordered]@{ id = 'id'; 名前 = '名前'; アイテム = '見た目'; ランク = 'ランク'; 採掘速度 = '採掘速度' } },
    @{ kinds = $null; to = 'gather_tools'; cols = [ordered]@{ id = 'id'; 名前 = '名前'; 見た目 = '見た目'; 種類 = '種類'; ランク = 'ランク' } }
  ) }
  drops = @{ kind = '種類'; unique_id = $false; rows = @(
    @{ kinds = @('敵'); to = 'enemy_drops'; cols = [ordered]@{ 敵 = '元'; 素材 = 'アイテム'; 最小 = '最小'; 最大 = '最大' } },
    @{ kinds = @('採取'); to = 'gather_drops'; cols = [ordered]@{ 採取物 = '元'; 素材 = 'アイテム'; 必要ランク = '必要ランク'; 確率 = '確率'; ランクごとの確率 = 'ランクごとの確率'; 最小 = '最小'; 最大 = '最大' } },
    @{ kinds = @('釣り'); to = 'fishing_pools'; cols = [ordered]@{ 中身 = '元'; 素材 = 'アイテム'; 重み = '重み'; 最小 = '最小'; 最大 = '最大' } },
    @{ kinds = @('作物'); to = 'crop_drops'; cols = [ordered]@{ 作物 = '元'; アイテム = 'アイテム'; 最小 = '最小'; 最大 = '最大' } }
  ) }
}

# ---------------------------------------------------------------- 取得

# タブは機能ごとのスプレッドシート(ファイル)に分けて置ける。config.json の sheets.<グループ名> = {sheet_id, tabs:{<キー>: gid}}
# (グループ名は自由。分け方の例は config.example.json)。sheets に無いタブは、古い形の sheet_id / tabs.<キー> から取る。
# 取得した中身は $fetched に持ち、誤りが無く生成できるときだけ data/<キー>.csv に書く(古いシートで手元の新しいCSVを上書きしないように)
$fetched = @{}
if (-not $Offline) {
  $configPath = Join-Path $toolDir 'config.json'
  if (-not (Test-Path $configPath)) {
    Write-Host 'config.json がありません。config.example.json をコピーして config.json を作り、各ファイルの sheet_id と各タブの gid を書いてください(config.json はgitの管理外です)。' -ForegroundColor Red
    exit 1
  }
  $config = Get-Content $configPath -Raw -Encoding UTF8 | ConvertFrom-Json
  if (-not $config.sheets -and -not $config.sheet_id) {
    Write-Host 'config.json に sheets も sheet_id もありません。スプレッドシートを用意して設定するか、-Offline を付けて data/*.csv から生成してください。' -ForegroundColor Red
    exit 1
  }
  # タブごとの取得元 キー => @{sheet, gid, where}
  $source = @{}
  $bad = @()
  $groups = @()
  if ($config.sheets) { foreach ($g in $config.sheets.PSObject.Properties) { $groups += @{ where = "sheets.$($g.Name)"; sheet = "$($g.Value.sheet_id)"; tabs = $g.Value.tabs } } }
  if ($config.tabs) { $groups += @{ where = 'tabs(古い形)'; sheet = "$($config.sheet_id)"; tabs = $config.tabs; old = $true } }
  foreach ($g in $groups) {
    if ($null -eq $g.tabs) { continue }
    foreach ($t in $g.tabs.PSObject.Properties) {
      $gid = "$($t.Value)"
      if ($gid -eq '') { continue }
      if (-not $Tabs.Contains($t.Name)) { Write-Host "警告: config.json の $($g.where) の「$($t.Name)」は今は無いタブです(無視します)。" -ForegroundColor Yellow; continue }
      if ($source.ContainsKey($t.Name)) {
        # 古い形は、新しい形に移したタブの残りなので、黙って新しい方を使う
        if (-not $g.old) { $bad += "タブ「$($Tabs[$t.Name])」($($t.Name)) が $($source[$t.Name].where) と $($g.where) の両方にあります" }
        continue
      }
      if ($g.sheet -eq '') { $bad += "$($g.where) の sheet_id が空です(タブ $($t.Name) の gid があるのに)"; continue }
      $source[$t.Name] = @{ sheet = $g.sheet; gid = $gid; where = $g.where }
    }
  }
  if ($bad.Count -gt 0) {
    Write-Host "config.json に誤りが $($bad.Count) 件あります。何も取得していません。" -ForegroundColor Red
    foreach ($b in $bad) { Write-Host "  $b" -ForegroundColor Red }
    exit 1
  }
  [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
  $client = New-Object Net.WebClient
  foreach ($key in $Tabs.Keys) {
    # 取得元が無いタブは、手元の data/<key>.csv を使う(タブを少しずつ移せるように)
    if (-not $source.ContainsKey($key)) {
      Write-Host "タブ「$($Tabs[$key])」は config.json に gid が無いので、取得せずに data/$key.csv を使います。" -ForegroundColor Yellow
      continue
    }
    $s = $source[$key]
    $url = "https://docs.google.com/spreadsheets/d/$($s.sheet)/export?format=csv&gid=$($s.gid)"
    try {
      $bytes = $client.DownloadData($url)
    } catch {
      Write-Host "タブ「$($Tabs[$key])」($($s.where))を取得できませんでした: $($_.Exception.Message)" -ForegroundColor Red
      Write-Host '  ファイルが「リンクを知っている全員が閲覧可」になっているか、sheet_id と gid が正しいか確認してください。' -ForegroundColor Red
      exit 1
    }
    $text = $utf8.GetString($bytes)
    if ($text.TrimStart().StartsWith('<')) {
      Write-Host "タブ「$($Tabs[$key])」($($s.where))の取得結果がCSVではありません(共有設定でログインを求められている可能性があります)。" -ForegroundColor Red
      exit 1
    }
    $fetched[$key] = $text
  }
  Write-Host "スプレッドシートから $($fetched.Count) タブを取得しました。" -ForegroundColor Cyan
}

# ---------------------------------------------------------------- 読み込み

$Errors = New-Object System.Collections.Generic.List[string]
function Add-Err([string]$tab, [int]$row, [string]$msg) {
  if ($row -gt 0) { $script:Errors.Add("[$tab] $row 行目: $msg") } else { $script:Errors.Add("[$tab] $msg") }
}
# 警告: 表示するが、生成は止めない
$Warnings = New-Object System.Collections.Generic.List[string]
function Add-Warn([string]$tab, [int]$row, [string]$msg) {
  if ($row -gt 0) { $script:Warnings.Add("[$tab] $row 行目: $msg") } else { $script:Warnings.Add("[$tab] $msg") }
}

# タブの中身: 取得したものがあればそれ、無ければ data/<key>.csv(どちらも無ければ $null)
function Tab-Text([string]$key) {
  if ($fetched.ContainsKey($key)) { return $fetched[$key].TrimStart([char]0xFEFF) }
  $path = Join-Path $dataDir "$key.csv"
  if (-not (Test-Path $path)) { return $null }
  return [IO.File]::ReadAllText($path, [Text.Encoding]::UTF8).TrimStart([char]0xFEFF)
}

function Read-Tab([string]$key) {
  $text = Tab-Text $key
  if ($null -eq $text) { Add-Err $Tabs[$key] 0 "data/$key.csv がありません"; return @() }
  $rows = @($text | ConvertFrom-Csv)
  $result = @()
  for ($i = 0; $i -lt $rows.Count; $i++) {
    $r = $rows[$i]
    $blank = $true
    foreach ($p in $r.PSObject.Properties) { if ("$($p.Value)".Trim() -ne '') { $blank = $false } }
    if ($blank) { continue }
    # 行番号はスプレッドシート上の行(1行目が見出し)
    $r | Add-Member -NotePropertyName __row -NotePropertyValue ($i + 2)
    $result += $r
  }
  return $result
}

function Cell($row, [string]$name) {
  $p = $row.PSObject.Properties[$name]
  if ($null -eq $p) { return '' }
  return "$($p.Value)".Trim()
}

$data = @{}
foreach ($key in $Tabs.Keys) { $data[$key] = Read-Tab $key }

# 見出しが揃っているか
$RequiredHeaders = @{
  stats            = @('種類','アイコン','名前','色','単位','抽選値','武器','成長')
  items            = @('id','種類','名前','見た目','部位','能力','every','効果','params')
  tools            = @('id','種類','名前','見た目','ランク','採掘速度')
  drops            = @('種類','元','アイテム','必要ランク','確率','ランクごとの確率','重み','最小','最大')
  enemies          = @('id','名前','色','見た目','HP','MP','攻撃','防御','防御係数','会心率','会心ダメージ','経験値','バニラ経験値','攻撃属性','物理耐性','火耐性','水耐性','木耐性','金耐性','土耐性','フィールドAI','防御の重み','命中時バフ','装備ドロップ','アクションAI','追う距離','射程','攻撃の間隔','予兆','範囲','移動の速さ','復活時間','ボス','行動回数','行動パターン')
  enemy_moves      = @('id','名前','対象','命中時バフ')
  enemy_gimmicks   = @('敵','id','重み','HP以下','クールダウン','params')
  enemy_growth     = @('ステータス','割合')
  enemy_action_moves = @('敵','id','形','射程','予兆','角度','威力','命中時バフ')
  altars           = @('id','名前','敵','捧げ物','追加の捧げ物')
  jobs             = @('id','名前','色','前提','経験値係数','成長')
  job_skills       = @('職業','id','名前','必要レベル','前提スキル','コスト','種類','params')
  job_passive_effects = @('種類','効果','params')
  magic_elements   = @('id','名前','種類','色','アイコン','アイテム','置き場所','系統','最大','組める系統','併用不可','前の段','必要な形','競合グループ','ステータス','ターン制','弾の処理','品名','品名の色','バフ')
  magic_values     = @('要素','コスト','相','params')
  combos           = @('id','適用','必須要素','禁止要素','発生元','挙動','支払い','params','説明')
  action_recipes   = @('id','段','要素','params','MPコスト','次のつなぎ','つなぎparams','つなぎMPコスト')
  special_material_effects = @('素材','発動条件','効果','魔法構成','params','レベルごとの成長','上限','説明')
  fusions          = @('id','名前','武器1','武器2','必要な改造','効果','params','説明','ヒント')
  enchants         = @('id','名前','対象','重み','上限','種類','params')
  buff_values      = @('バフ','時間','最大段数','間隔','params')
  buff_effects     = @('バフ','効果','イベント','params')
  player_base      = @('ステータス','値','レベル成長')
  config           = @('キー','値','説明')
  weapons          = @('id','元アイテム','名前','基礎ステ','基礎ステ値','ボーナス','ボーナス値','最大レベル','ティア','射程','魔法ダメージ%','物理','火','水','木','金','土')
  forge_recipes    = @('素材','触媒','武器id')
  equipment        = @('id','元アイテム','名前','部位','シリーズ','メイン','メイン値','最大レベル','色')
  sets             = @('id','名前','2部位ボーナス')
  set_effects      = @('シリーズ','event','kind','params','説明')
  workshop_recipes = @('素材','部位','装備id')
  mines            = @('id','名前','範囲','入口','リセット間隔')
  veins            = @('id','鉱石ブロック','原石','必要ランク','レア度の重み','構造物')
  refine_main      = @('原石','素材','重み','レア度ごとの重み','個数','段階ごとの個数')
  refine_by        = @('原石','素材','確率','レア度ごとの確率','段階ごとの確率','個数')
  pre_by           = @('機械','原石','素材','確率','レア度ごとの確率','個数')
  fuels            = @('アイテム','回数')
  casings          = @('id','名前','ブロック','処理速度','副産物の確率','燃料の消費量')
  processes        = @('id','機械','材料','液体','秒数','出るもの','出る液体')
  gathers          = @('id','名前','見た目','採った後の見た目','道具','復活時間')
  fishing_spots    = @('id','範囲','天気','時間帯','中身')
  magic_crops      = @('id','名前','種の見た目','作物の見た目','段階数','成長時間','エッセンス','最小','最大','種が増える確率')
  aspects          = @('id','名前','色','混ぜ方')
  breakdowns       = @('アイテム','相')
  scans            = @('id','名前','種類','対象','相')
  researches       = @('id','名前','アイコン','コスト','前提','観測','相','解放')
  recipes          = @('id','名前','形','材料','出るもの','個数')
  npcs             = @('id','名前','見た目','座標','向き','役割','入口')
  dialogues        = @('id','話す人','本文','次','選択肢','処理','全員')
  quests           = @('id','名前','種類','説明','報酬')
  quest_stages     = @('クエスト','段階','目標','対象','数','説明')
  shops            = @('店','品物','個数','買値','売値')
  menu             = @('名前','説明','関数')
}
foreach ($key in $Tabs.Keys) {
  $text = Tab-Text $key
  if ($null -eq $text) { continue }
  $first = ($text -split "`r?`n")[0]
  $heads = @($first | ConvertFrom-Csv -Header (1..64) | ForEach-Object { $_.PSObject.Properties.Value } | Where-Object { $_ })
  foreach ($h in $RequiredHeaders[$key]) { if ($heads -notcontains $h) { Add-Err $Tabs[$key] 1 "見出し「$h」の列がありません" } }
  foreach ($r in $data[$key]) {
    foreach ($h in $RequiredHeaders[$key]) {
      if ($h -notin @('本文','説明') -and [string]$r.$h -match '[\r\n]') {
        Add-Err $Tabs[$key] $r.__row "「$h」に改行は使えません"
      }
    }
  }
}

# まとめたタブの行を、今までのタブの見出しを持つ行に作り直して $data.<今までのキー> に入れる(シートの順のまま。行番号はまとめたタブのもの)。
# エラーの文に出るタブ名も、まとめたタブの名前にする
foreach ($mk in $Merged.Keys) {
  $m = $Merged[$mk]
  $allCols = @(@($m.rows | ForEach-Object { @($_.cols.Values) }) + $m.kind | Select-Object -Unique)
  $kindNames = @($m.rows | Where-Object { $_.kinds } | ForEach-Object { $_.kinds })
  foreach ($t in $m.rows) { $data[$t.to] = @(); $Tabs[$t.to] = $Tabs[$mk] }
  $seenIds = @{}
  foreach ($r in $data[$mk]) {
    $n = $r.__row; $kind = Cell $r $m.kind
    if ($kind -eq '') { Add-Err $Tabs[$mk] $n "「$($m.kind)」が空です"; continue }
    $t = @($m.rows | Where-Object { $_.kinds -and $_.kinds -contains $kind })[0]
    if ($null -eq $t) { $t = @($m.rows | Where-Object { -not $_.kinds })[0] }
    if ($null -eq $t) { Add-Err $Tabs[$mk] $n "「$($m.kind)」($kind) は $($kindNames -join ' / ') のどれかにしてください"; continue }
    $used = @(@($t.cols.Values) + $m.kind)
    foreach ($c in $allCols) { if ($used -notcontains $c -and (Cell $r $c) -ne '') { Add-Err $Tabs[$mk] $n "種類「$kind」の行には「$c」を書かないでください" } }
    if ($m.unique_id) {
      $id = Cell $r 'id'
      if ($id -ne '' -and $seenIds.ContainsKey($id)) { Add-Err $Tabs[$mk] $n "id「$id」が $($seenIds[$id]) 行目と重なっています"; continue }
      $seenIds[$id] = $n
    }
    $o = [ordered]@{}
    foreach ($old in $t.cols.Keys) { $o[$old] = Cell $r $t.cols[$old] }
    $o['__row'] = $n
    $data[$t.to] += [pscustomobject]$o
  }
}

# ---------------------------------------------------------------- 検証に使う一覧

# ステータスの種類($StatTypes)は「ステータス」タブのうち、成長があるもの(成長の表に無い種類は強化台で伸びないため)。
# 下の「ステータスの表」で作る

function Read-Fn([string]$rel) { return [IO.File]::ReadAllText((Join-Path $fnRoot $rel), [Text.Encoding]::UTF8) }
# 関数の中の $(…) の名前の一覧(必要な params を知るため)
function Macro-Args([string]$body) { return @([regex]::Matches($body, '\$\(([a-z_]+)\)') | ForEach-Object { $_.Groups[1].Value } | Select-Object -Unique) }

# 4部位効果のkind: equip/effect/<kind>.mcfunction があるもの。必要なparamsはその関数の $(…) から読む
$EffectParams = @{}
foreach ($f in Get-ChildItem (Join-Path $fnRoot 'equip\effect') -Filter *.mcfunction) {
  $body = [IO.File]::ReadAllText($f.FullName, [Text.Encoding]::UTF8)
  $EffectParams[$f.BaseName] = @([regex]::Matches($body, '\$\(([a-z_]+)\)') | ForEach-Object { $_.Groups[1].Value } | Select-Object -Unique)
}
# 消耗品の効果の種類: consumable/effect/<kind>.mcfunction があるもの(説明文の consumable/lore/<kind>.mcfunction も要る)。
# 必要なparamsはその関数の $(…) から読む
$ConsumableParams = @{}
$consumableEffectDir = Join-Path $fnRoot 'consumable\effect'
if (Test-Path $consumableEffectDir) {
  foreach ($f in Get-ChildItem $consumableEffectDir -Filter *.mcfunction) {
    $body = [IO.File]::ReadAllText($f.FullName, [Text.Encoding]::UTF8)
    $ConsumableParams[$f.BaseName] = @([regex]::Matches($body, '\$\(([a-z_]+)\)') | ForEach-Object { $_.Groups[1].Value } | Select-Object -Unique)
  }
}
# 割合(percent)と固定値(flat)を組み合わせる回復の効果。無い方は0で補う
$HealKinds = @('heal_hp','heal_mp')

# ステータスの名前(test.status.base.<名前>)。「プレイヤー初期値」タブと「バフ効果」タブの両方で使う
$BaseStats = @([regex]::Matches((Read-Fn 'init\scoreboard.mcfunction'), 'test\.status\.base\.([a-z_]+)(?:\.hi)? dummy') | ForEach-Object { $_.Groups[1].Value })
# 大きな数(hi/lo の組)で持つステータス。init/scoreboard が test.status.base.<名前>.hi / .lo で用意しているもの。
# 実行時は asset.big_stat.<名前>(stat_scores が書く)で見分ける
$BigStats = @([regex]::Matches((Read-Fn 'init\scoreboard.mcfunction'), 'test\.status\.base\.([a-z_]+)\.hi dummy') | ForEach-Object { $_.Groups[1].Value })
# 内部の値(long の文字列)を大きな数 hi×10000+lo に分ける(lo は 0〜9999、符号は hi だけ)
function Split-Big($tab, $row, $col, [string]$value) {
  $v = [long]$value
  $hi = [long][Math]::Floor([decimal]$v / 10000)
  if ($hi -gt 2147483647 -or $hi -lt -2147483647) { Add-Err $tab $row "「$col」($value) が大きすぎます"; $hi = 0 }
  return @{ hi = $hi; lo = $v - $hi * 10000 }
}

$Events = @('magic_cast','attack_hit','damaged')
$Parts = @('head','chest','legs','feet','accessory')

$IdPattern = '^[a-z0-9_]+$'
$ItemPattern = '^([a-z0-9_.-]+:)?[a-z0-9_./-]+$'
# 素材・原石・加工途中の原石・目印の元のアイテム(全部これ1種類に揃え、見た目は item_model で付ける)。
# バニラのクラフト・かまど・ディスペンサーなどはアイテムのidだけを見るので、素材がバニラのアイテムとして使われないようにする。
# 回復コンパスは 26.3 と 26.4 の jar で確かめた: どのレシピの材料にもならず(タグは compasses だけで、データでは使われていない)、
# 燃料・コンポスター・醸造・ディスペンサーの特別な動き・右クリック・設置のどれにも当たらず、64個まで重なる
$CommonBaseItem = 'minecraft:recovery_compass'
$NumPattern = '^-?\d+(\.\d+)?$'
# MPは内部では100倍の整数。ゲーム内のMPの表示(test:big/text)と同じく100で割り、カンマを付けて末尾の0を省く
function Mp-Text($v) { ([decimal]$v / 100).ToString('#,0.##', [Globalization.CultureInfo]::InvariantCulture) }

# 「バフ効果」タブの効果の書き方を読むもの(関数を足すだけ)
. (Join-Path $toolDir 'buff-effects.ps1')

function Esc([string]$s) { return $s.Replace('\', '\\').Replace('"', '\"').Replace("`r", '\r').Replace("`n", '\n').Replace("`t", '\t') }
# アイコンの列: セルの \uE000(リソースパックの文字)は SNBT の書き方のまま残す(Esc だと \\uE000 になって壊れる)
function Esc-Icon([string]$s) { return (Esc $s) -replace '\\\\u([0-9A-Fa-f]{4})', '\u$1' }
function Json-Str([string]$s) { return (ConvertTo-Json -InputObject $s -Compress) }
# 任意の「説明」列を、宣言の末尾に足す ,desc:"…"(空なら何も足さない)。Dialog のボタンのポインタの説明になる
function Desc-Field([string]$d) { if ($d -eq '') { return '' } return ",desc:`"$(Esc $d)`"" }

function Split-Ids([string]$text) { return @($text -split ';' | ForEach-Object { $_.Trim() } | Where-Object { $_ -ne '' }) }
function Snbt-Strs($ids) { $q = @(foreach ($i in $ids) { '"' + $i + '"' }) -join ','; return "[$q]" }
function Check-Id($tab, $row, $col, $value) {
  if ($value -eq '') { Add-Err $tab $row "「$col」が空です"; return $false }
  if ($value -cnotmatch $IdPattern) { Add-Err $tab $row "「$col」($value) は半角英小文字・数字・_ だけで書いてください"; return $false }
  return $true
}
function Check-Num($tab, $row, $col, $value, [bool]$required) {
  if ($value -eq '') { if ($required) { Add-Err $tab $row "「$col」が空です" }; return }
  if ($value -notmatch $NumPattern) { Add-Err $tab $row "「$col」($value) が数値ではありません" }
}
function Check-Stat($tab, $row, $col, $value) {
  if ($value -eq '') { Add-Err $tab $row "「$col」が空です"; return }
  if ($StatTypes -notcontains $value) { Add-Err $tab $row "「$col」の $value は「ステータス」タブに成長のあるステータスとしてありません" }
}

# 「a=1; b=x」の形を {キー=値} の順序付き表にする
function Parse-Pairs($tab, $row, $col, [string]$text, [string]$sep) {
  $map = [ordered]@{}
  if ($text -eq '') { return $map }
  foreach ($part in ($text -split $sep)) {
    $p = $part.Trim()
    if ($p -eq '') { continue }
    $kv = $p -split '=', 2
    if ($kv.Count -ne 2 -or $kv[0].Trim() -eq '') { Add-Err $tab $row "「$col」の「$p」は キー=値 の形で書いてください"; continue }
    $map[$kv[0].Trim()] = $kv[1].Trim()
  }
  return $map
}
function Check-NoDupKeys($tab, $row, $col, [string]$text, [string]$sep) {
  $seen = @{}
  foreach ($part in ($text -split $sep)) {
    $p = $part.Trim(); if ($p -eq '') { continue }
    $kv = $p -split '=', 2
    if ($kv.Count -ne 2) { continue }
    $k = $kv[0].Trim(); if ($k -eq '') { continue }
    if ($seen.ContainsKey($k)) { Add-Err $tab $row "「$col」のキー「$k」が重複しています" }
    $seen[$k] = $true
  }
}
function Snbt-Value([string]$v) { if ($v -match $NumPattern) { return $v } else { return "`"$(Esc $v)`"" } }

# 表示の単位(装備の説明文と同じ)の値を、内部の値(×100の整数)にする。整数にならなければ誤り
function To-Internal($tab, $row, $col, [string]$value) {
  if ($value -notmatch $NumPattern) { Add-Err $tab $row "「$col」($value) が数値ではありません"; return '0' }
  $d = [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture) * 100
  if ($d -ne [decimal]::Truncate($d)) { Add-Err $tab $row "「$col」($value) は小数第2位までにしてください(内部では×100の整数で持つため)"; return '0' }
  return ([long]$d).ToString()
}
# 一度に落とす個数の上限。test:item/drop_at はアイテムをその場で summon するので、1スタック(64)を超えると何も出ない
function Check-MaxDrop($tab, $row, [string]$value) {
  if ([int]$value -gt 64) { Add-Err $tab $row "「最大」($value) は64以下にしてください(一度に1スタックまでしか落とせないため)"; return $false }
  return $true
}
function Check-Int($tab, $row, $col, [string]$value, [int]$min) {
  if ($value -notmatch '^-?\d+$' -or [long]$value -lt $min) { Add-Err $tab $row "「$col」($value) は$min 以上の整数にしてください"; return $false }
  return $true
}
# ---------------------------------------------------------------- ステータスの表(サブステータスの抽選・成長・説明文の表示)

$StatTypes = @()
$substatWeapon = New-Object System.Collections.Generic.List[string]
$substatArmor = New-Object System.Collections.Generic.List[string]
$statDisplay = New-Object System.Collections.Generic.List[string]
$statGrow = New-Object System.Collections.Generic.List[string]
$statSeen = @{}
$StatLabel = @{}
foreach ($r in $data.stats) {
  $tab = $Tabs.stats; $n = $r.__row
  $t = Cell $r '種類'
  if ($t -cnotmatch '^[a-z_]+$') { Add-Err $tab $n "「種類」($t) は半角英小文字と _ で書いてください(例: atk_add)"; continue }
  if ($statSeen.ContainsKey($t)) { Add-Err $tab $n "種類「$t」が重複しています"; continue }
  $statSeen[$t] = $true
  $icon = Cell $r 'アイコン'; $label = Cell $r '名前'; $color = Cell $r '色'; $unit = Cell $r '単位'
  if ($icon -eq '' -or $label -eq '' -or $color -eq '') { Add-Err $tab $n '「アイコン」「名前」「色」は空にできません' }
  $statDisplay.Add("{type:`"$t`",icon:`"$(Esc-Icon $icon)`",label:`"$(Esc $label)`",color:`"$color`",unit:`"$(Esc $unit)`"}")
  $StatLabel[$t] = @{ label = $label; color = $color; unit = $unit }

  $roll = Cell $r '抽選値'; $weapon = Cell $r '武器'; $grow = Cell $r '成長'
  if ($weapon -ne '' -and $weapon -ne '1') { Add-Err $tab $n "「武器」($weapon) は 1 か空にしてください(1 なら武器でも抽選に出る)" }
  if ($roll -ne '') {
    Check-Num $tab $n '抽選値' $roll $true
    $entry = "{type:`"$t`",value:$($roll)d}"
    if ($weapon -eq '1') { $substatWeapon.Add($entry) } else { $substatArmor.Add($entry) }
  } elseif ($weapon -eq '1') { Add-Err $tab $n '「武器」が 1 なのに「抽選値」が空です' }
  if ($grow -ne '') {
    Check-Num $tab $n '成長' $grow $true
    $statGrow.Add("{type:`"$t`",value:$($grow)d}")
    $StatTypes += $t
  }
}
if ($substatWeapon.Count -eq 0) { Add-Err $Tabs.stats 0 '武器でも抽選に出るステータス(「武器」が 1)が1つもありません' }

# ---------------------------------------------------------------- 素材(鍛冶場・工房の材料、触媒、特殊素材、型紙)

$MaterialRoles = [ordered]@{ '素材' = 'material'; '触媒' = 'catalyst'; '特殊' = 'special'; '型紙' = 'pattern'; 'エッセンス' = 'essence'; 'セル' = 'cell' }
$DamageCols = [ordered]@{ '物理'='physics'; '火'='fire'; '水'='water'; '木'='wood'; '金'='metal'; '土'='earth' }
$materials = [ordered]@{}
$materialDecls = New-Object System.Collections.Generic.List[string]
foreach ($r in $data.materials) {
  $tab = $Tabs.materials; $n = $r.__row
  $id = Cell $r 'id'
  if (-not (Check-Id $tab $n 'id' $id)) { continue }
  if ($materials.Contains($id)) { Add-Err $tab $n "id「$id」が重複しています"; continue }
  $item = Cell $r '元アイテム'; $name = Cell $r '名前'; $roleJa = Cell $r '種類'; $part = Cell $r '部位'
  if ($item -notmatch $ItemPattern) { Add-Err $tab $n "「元アイテム」($item) がアイテムidの形ではありません" }
  if ($name -eq '') { Add-Err $tab $n '「名前」が空です' }
  if (-not $MaterialRoles.Contains($roleJa)) { Add-Err $tab $n "「種類」($roleJa) は $(@($MaterialRoles.Keys) -join ' / ') のどれかにしてください"; continue }
  $role = $MaterialRoles[$roleJa]
  if ($role -eq 'pattern') {
    if ($Parts -notcontains $part) { Add-Err $tab $n "型紙の「部位」($part) は $($Parts -join ' / ') のどれかにしてください" }
    $snbt = "pattern:{part:`"$part`"}"
  } else {
    if ($part -ne '') { Add-Err $tab $n '「部位」は型紙のときだけ書いてください' }
    # エッセンス(魔法作物から採れる)は material ではなく essence で持ち、鍛冶場・防具工房の材料として受け付けないようにする
    $snbt = if ($role -eq 'essence') { "essence:{kind:`"$id`"}" } else { "material:{kind:`"$id`"}" }
  }
  # 元のアイテムは全素材 $CommonBaseItem。「元アイテム」列は見た目(item_model)に使う
  $model = if ($item -match ':') { $item } else { "minecraft:$item" }
  $materials[$id] = @{ role = $role; model = $model; name = $name; part = $part }
  # 改造(鍛冶台): 種類が 素材 の行だけ。効果 element(params の element を属性にする)/ reroll(サブステの伸び方を振り直す)
  $modKind = Cell $r '改造'; $modSnbt = ''
  $modParams = Parse-Pairs $tab $n 'params' (Cell $r '改造params') ';'
  if ($modKind -ne '') {
    if ($role -ne 'material') { Add-Err $tab $n '「効果」(改造)は種類が 素材 の行だけに書けます' }
    elseif ($modKind -ceq 'element') {
      $el = $modParams['element']
      $els = @('physics', 'fire', 'water', 'wood', 'metal', 'earth')
      if ($els -cnotcontains $el) { Add-Err $tab $n "改造 element の params の element($el) は $($els -join ' / ') のどれかにしてください" }
      else { $modSnbt = ",modify:{kind:`"element`",element:`"$el`"}"; $materials[$id].mod = "$(@($DamageCols.Keys | Where-Object { $DamageCols[$_] -eq $el })[0])属性にする" }
    }
    elseif ($modKind -ceq 'reroll') { $modSnbt = ',modify:{kind:"reroll"}'; $materials[$id].mod = 'サブステの伸び直し' }
    else { Add-Err $tab $n "素材の「効果」(改造)は element / reroll のどちらかにしてください($modKind)" }
  } elseif ($modParams.Count -gt 0) { Add-Err $tab $n '「params」は「効果」(改造)を書いた素材の行だけに書けます' }
  $materialDecls.Add("data modify storage test: asset.material.$id set value {item:`"$CommonBaseItem`",model:`"$model`",name:`"$(Esc $name)`",role:`"$role`",data:{$snbt}$modSnbt}")
  $materialDecls.Add("data modify storage test: asset.material_ids append value `"$id`"")
}
$specialMaterialIds = @($materials.Keys | Where-Object { $materials[$_].role -eq 'special' })

# ---------------------------------------------------------------- 武器

$weaponIds = @{}
$weaponDecls = New-Object System.Collections.Generic.List[string]
$DamageKeys = @('atk','hp_max','def','base')

foreach ($r in $data.weapons) {
  $tab = $Tabs.weapons; $n = $r.__row
  $id = Cell $r 'id'
  if (-not (Check-Id $tab $n 'id' $id)) { continue }
  if ($weaponIds.ContainsKey($id)) { Add-Err $tab $n "id「$id」が重複しています"; continue }
  $weaponIds[$id] = $true

  $item = Cell $r '元アイテム'; $name = Cell $r '名前'
  if ($item -notmatch $ItemPattern) { Add-Err $tab $n "「元アイテム」($item) がアイテムidの形ではありません" }
  if ($name -eq '') { Add-Err $tab $n '「名前」が空です' }

  $cd = New-Object System.Collections.Generic.List[string]
  foreach ($pair in @(@('ボーナス','ボーナス値','status_bonus'), @('基礎ステ','基礎ステ値','base_status'))) {
    $t = Cell $r $pair[0]; $v = Cell $r $pair[1]
    if ($t -eq '' -and $v -eq '') { continue }
    Check-Stat $tab $n $pair[0] $t; Check-Num $tab $n $pair[1] $v $true
    $cd.Add("$($pair[2]):{type:`"$t`",value:$v}")
  }
  $maxLevel = Cell $r '最大レベル'; Check-Num $tab $n '最大レベル' $maxLevel $true
  $cd.Add("level:0,max_level:$maxLevel")
  $tier = Cell $r 'ティア'; Check-Num $tab $n 'ティア' $tier $false
  if ($tier -ne '') { $cd.Add("tier:$tier") }
  $reach = Cell $r '射程'; Check-Num $tab $n '射程' $reach $false
  if ($reach -ne '') { $cd.Add("weapon:[{type:`"reach`",value:$reach}]") }
  $mdb = Cell $r '魔法ダメージ%'; Check-Num $tab $n '魔法ダメージ%' $mdb $false
  if ($mdb -ne '') { $cd.Add("magic_damage_bonus:$mdb") }

  $dmg = New-Object System.Collections.Generic.List[string]
  foreach ($col in $DamageCols.Keys) {
    $spec = Parse-Pairs $tab $n $col (Cell $r $col) ','
    if ($spec.Count -eq 0) { continue }
    $terms = New-Object System.Collections.Generic.List[string]
    foreach ($k in $spec.Keys) {
      if ($DamageKeys -notcontains $k) { Add-Err $tab $n "「$col」の $k は使えません(atk / hp_max / def / base)"; continue }
      Check-Num $tab $n $col $spec[$k] $true
      $terms.Add("$($k):$($spec[$k])")
    }
    $dmg.Add("$($DamageCols[$col]):{$($terms -join ',')}")
  }
  if ($dmg.Count -gt 0) { $cd.Add("damage:{$($dmg -join ',')}") }

  $nameSnbt = "[{italic:0b,text:`"$(Esc $name) `"},{color:gray,text:`"Level`"},{color:aqua,text:`"0`"}]"
  $weaponDecls.Add("data modify storage test: asset.$id set value {item:`"$item`",components:{`"minecraft:custom_name`":$nameSnbt,`"minecraft:custom_data`":{$($cd -join ',')}}}")
}

# 鍛冶場レシピ: 素材ごとに1ファイル
$forgeByMaterial = [ordered]@{}
foreach ($r in $data.forge_recipes) {
  $tab = $Tabs.forge_recipes; $n = $r.__row
  $mat = Cell $r '素材'; $cat = Cell $r '触媒'; $wid = Cell $r '武器id'
  if (-not (Check-Id $tab $n '素材' $mat)) { continue }
  if (-not (Check-Id $tab $n '触媒' $cat)) { continue }
  if (-not $materials.Contains($mat) -or $materials[$mat].role -ne 'material') { Add-Err $tab $n "素材「$mat」が「アイテム」タブに種類「素材」としてありません"; continue }
  if ($cat -ne 'none' -and (-not $materials.Contains($cat) -or $materials[$cat].role -ne 'catalyst')) { Add-Err $tab $n "触媒「$cat」が「アイテム」タブに種類「触媒」としてありません(触媒なしは none)"; continue }
  if (-not $weaponIds.ContainsKey($wid)) { Add-Err $tab $n "武器id「$wid」が「武器」タブにありません"; continue }
  if (-not $forgeByMaterial.Contains($mat)) { $forgeByMaterial[$mat] = [ordered]@{} }
  if ($forgeByMaterial[$mat].Contains($cat)) { Add-Err $tab $n "素材 $mat × 触媒 $cat の組み合わせが重複しています"; continue }
  $forgeByMaterial[$mat][$cat] = $wid
}

# ---------------------------------------------------------------- シリーズ・4部位効果

$setIds = [ordered]@{}
foreach ($r in $data.sets) {
  $tab = $Tabs.sets; $n = $r.__row
  $id = Cell $r 'id'
  if (-not (Check-Id $tab $n 'id' $id)) { continue }
  if ($setIds.Contains($id)) { Add-Err $tab $n "id「$id」が重複しています"; continue }
  $label = Cell $r '名前'
  if ($label -eq '') { Add-Err $tab $n '「名前」が空です' }
  $bonus = Parse-Pairs $tab $n '2部位ボーナス' (Cell $r '2部位ボーナス') ';'
  $b2 = New-Object System.Collections.Generic.List[string]
  foreach ($k in $bonus.Keys) {
    if ($StatTypes -notcontains $k) { Add-Err $tab $n "「2部位ボーナス」の $k は「ステータス」タブに成長のあるステータスとしてありません" }
    Check-Num $tab $n '2部位ボーナス' $bonus[$k] $true
    $b2.Add("{type:`"$k`",value:$($bonus[$k])}")
  }
  $setIds[$id] = @{ label = $label; bonus2 = $b2; bonus4 = (New-Object System.Collections.Generic.List[string]) }
}

foreach ($r in $data.set_effects) {
  $tab = $Tabs.set_effects; $n = $r.__row
  $sid = Cell $r 'シリーズ'; $event = Cell $r 'event'; $kind = Cell $r 'kind'; $desc = Cell $r '説明'
  if (-not $setIds.Contains($sid)) { Add-Err $tab $n "シリーズ「$sid」が「シリーズ」タブにありません"; continue }
  if ($Events -notcontains $event) { Add-Err $tab $n "event「$event」は $($Events -join ' / ') のどれかにしてください"; continue }
  if (-not $EffectParams.ContainsKey($kind)) { Add-Err $tab $n "kind「$kind」の関数 equip/effect/$kind.mcfunction がありません(今あるもの: $(@($EffectParams.Keys) -join ' / '))"; continue }
  if ($desc -eq '') { Add-Err $tab $n '「説明」が空です(説明文に出す文)' }
  $params = Parse-Pairs $tab $n 'params' (Cell $r 'params') ';'
  foreach ($need in $EffectParams[$kind]) { if (-not $params.Contains($need)) { Add-Err $tab $n "kind「$kind」には params の $need が必要です" } }
  $ps = @($params.Keys | ForEach-Object { "$($_):$(Snbt-Value $params[$_])" }) -join ','
  $setIds[$sid].bonus4.Add("{event:`"$event`",kind:`"$kind`",params:{$ps},desc:`"$(Esc $desc)`"}")
}

# ---------------------------------------------------------------- 防具・アクセサリー

$equipIds = @{}
$equipDecls = New-Object System.Collections.Generic.List[string]
foreach ($r in $data.equipment) {
  $tab = $Tabs.equipment; $n = $r.__row
  $id = Cell $r 'id'
  if (-not (Check-Id $tab $n 'id' $id)) { continue }
  if ($equipIds.ContainsKey($id) -or $weaponIds.ContainsKey($id)) { Add-Err $tab $n "id「$id」が重複しています(武器のidとも重ねられません)"; continue }
  $equipIds[$id] = $true

  $item = Cell $r '元アイテム'; $name = Cell $r '名前'; $part = Cell $r '部位'; $sid = Cell $r 'シリーズ'
  if ($item -notmatch $ItemPattern) { Add-Err $tab $n "「元アイテム」($item) がアイテムidの形ではありません" }
  if ($name -eq '') { Add-Err $tab $n '「名前」が空です' }
  if ($Parts -notcontains $part) { Add-Err $tab $n "「部位」($part) は $($Parts -join ' / ') のどれかにしてください" }
  if ($sid -ne '' -and -not $setIds.Contains($sid)) { Add-Err $tab $n "シリーズ「$sid」が「シリーズ」タブにありません" }
  $mt = Cell $r 'メイン'; $mv = Cell $r 'メイン値'
  Check-Stat $tab $n 'メイン' $mt; Check-Num $tab $n 'メイン値' $mv $true
  $maxLevel = Cell $r '最大レベル'; Check-Num $tab $n '最大レベル' $maxLevel $true

  $equip = "slot:`"$part`""
  if ($sid -ne '') { $equip += ",set:`"$sid`"" }
  $comps = New-Object System.Collections.Generic.List[string]
  $comps.Add("`"minecraft:custom_name`":[{italic:0b,text:`"$(Esc $name) `"},{color:gray,text:`"Level`"},{color:aqua,text:`"0`"}]")
  $color = Cell $r '色'
  if ($color -ne '') {
    if ($color -notmatch '^#[0-9a-fA-F]{6}$') { Add-Err $tab $n "「色」($color) は #RRGGBB の形で書いてください" }
    else { $comps.Add("`"minecraft:dyed_color`":$([Convert]::ToInt32($color.Substring(1), 16))") }
  }
  # 防具はバニラの防具点を消す(防御はこのパックのステータスで扱うため)
  if ($part -ne 'accessory') { $comps.Add('"minecraft:attribute_modifiers":[]') }
  $comps.Add("`"minecraft:custom_data`":{equip:{$equip},status_bonus:{type:`"$mt`",value:$mv},level:0,max_level:$maxLevel}")
  $equipDecls.Add("data modify storage test: asset.equip.items.$id set value {item:`"$item`",components:{$($comps -join ',')}}")
}

# 防具工房レシピ: 素材ごとに1ファイル
$workshopByMaterial = [ordered]@{}
foreach ($r in $data.workshop_recipes) {
  $tab = $Tabs.workshop_recipes; $n = $r.__row
  $mat = Cell $r '素材'; $part = Cell $r '部位'; $eid = Cell $r '装備id'
  if (-not (Check-Id $tab $n '素材' $mat)) { continue }
  if (-not $materials.Contains($mat) -or $materials[$mat].role -ne 'material') { Add-Err $tab $n "素材「$mat」が「アイテム」タブに種類「素材」としてありません"; continue }
  if ($Parts -notcontains $part) { Add-Err $tab $n "「部位」($part) は $($Parts -join ' / ') のどれかにしてください"; continue }
  if (-not $equipIds.ContainsKey($eid)) { Add-Err $tab $n "装備id「$eid」が「防具」タブにありません"; continue }
  if (-not $workshopByMaterial.Contains($mat)) { $workshopByMaterial[$mat] = [ordered]@{} }
  if ($workshopByMaterial[$mat].Contains($part)) { Add-Err $tab $n "素材 $mat × 部位 $part の組み合わせが重複しています"; continue }
  $workshopByMaterial[$mat][$part] = $eid
}

# ---------------------------------------------------------------- ルーン(付与台で装備の自動発動の枠に入れ、常に能力を上げる)

$runeIds = @{}
$runeDecls = New-Object System.Collections.Generic.List[string]
foreach ($r in $data.runes) {
  $tab = $Tabs.runes; $n = $r.__row
  $id = Cell $r 'id'
  if (-not (Check-Id $tab $n 'id' $id)) { continue }
  if ($runeIds.ContainsKey($id)) { Add-Err $tab $n "id「$id」が重複しています"; continue }
  $runeIds[$id] = $true

  $item = Cell $r '元アイテム'; $name = Cell $r '名前'
  if ($item -notmatch $ItemPattern) { Add-Err $tab $n "「元アイテム」($item) がアイテムidの形ではありません" }
  if ($name -eq '') { Add-Err $tab $n '「名前」が空です' }

  $stats = Parse-Pairs $tab $n '能力' (Cell $r '能力') ';'
  if ($stats.Count -eq 0) { Add-Err $tab $n '「能力」が空です(例: atk_m=5; def_add=20)' }
  $parts = @()
  foreach ($k in $stats.Keys) {
    Check-Stat $tab $n '能力' $k
    Check-Num $tab $n '能力' $stats[$k] $true
    $parts += "{type:`"$k`",value:$($stats[$k])}"
  }
  $runeDecls.Add("data modify storage test: asset.rune.$id set value {item:`"$item`",name:`"$(Esc $name)`",status:[$($parts -join ',')]}")
  $runeDecls.Add("data modify storage test: asset.rune_ids append value `"$id`"")
}

# ---------------------------------------------------------------- 消耗品(付与台で装備の自動発動の枠に設定し、イベント every 回ごとに1個自動で使う)

$consumableIds = @{}
$consumableDecls = New-Object System.Collections.Generic.List[string]
foreach ($r in $data.consumables) {
  $tab = $Tabs.consumables; $n = $r.__row
  $id = Cell $r 'id'
  if (-not (Check-Id $tab $n 'id' $id)) { continue }
  if ($consumableIds.ContainsKey($id)) { Add-Err $tab $n "id「$id」が重複しています"; continue }
  $consumableIds[$id] = $true

  $item = Cell $r '元アイテム'; $name = Cell $r '名前'; $every = Cell $r 'every'; $kind = Cell $r '効果'
  if ($item -notmatch $ItemPattern) { Add-Err $tab $n "「元アイテム」($item) がアイテムidの形ではありません" }
  if ($name -eq '') { Add-Err $tab $n '「名前」が空です' }
  if ($every -notmatch '^\d+$' -or [int]$every -lt 1) { Add-Err $tab $n "「every」($every) は1以上の整数にしてください(イベントが何回起きるごとに1個使うか)" }

  if (-not $ConsumableParams.ContainsKey($kind)) { Add-Err $tab $n "効果「$kind」の関数 consumable/effect/$kind.mcfunction がありません(今あるもの: $(@($ConsumableParams.Keys) -join ' / '))"; continue }
  if (-not (Test-Path (Join-Path $fnRoot "consumable\lore\$kind.mcfunction"))) { Add-Err $tab $n "効果「$kind」の説明文の関数 consumable/lore/$kind.mcfunction がありません"; continue }

  $params = Parse-Pairs $tab $n 'params' (Cell $r 'params') ';'
  if ($HealKinds -contains $kind) {
    foreach ($k in @('percent','flat')) {
      if (-not $params.Contains($k)) { $params[$k] = '0' }
      if ($params[$k] -notmatch '^\d+$') { Add-Err $tab $n "効果「$kind」の params の $k ($($params[$k])) は0以上の整数にしてください" }
    }
    if ($params['percent'] -match '^\d+$' -and $params['flat'] -match '^\d+$' -and ([int]$params['percent'] + [int]$params['flat']) -lt 1) {
      Add-Err $tab $n "効果「$kind」の params は percent(最大値の何%)か flat(固定値)のどちらかを1以上にしてください"
    }
  }
  # 蘇生: 倒れた味方のHPを最大値の percent% で戻す
  if ($kind -eq 'revive' -and $params.Contains('percent') -and ($params['percent'] -notmatch '^\d+$' -or [int]$params['percent'] -lt 1 -or [int]$params['percent'] -gt 100)) {
    Add-Err $tab $n "効果「revive」の params の percent ($($params['percent'])) は1〜100の整数にしてください"
  }
  foreach ($need in $ConsumableParams[$kind]) { if (-not $params.Contains($need)) { Add-Err $tab $n "効果「$kind」には params の $need が必要です" } }
  $ps = @($params.Keys | ForEach-Object { "$($_):$(Snbt-Value $params[$_])" }) -join ','

  $consumableDecls.Add("data modify storage test: asset.consumable.$id set value {item:`"$item`",name:`"$(Esc $name)`",every:$every,effect:{kind:`"$kind`",params:{$ps}}}")
  $consumableDecls.Add("data modify storage test: asset.consumable_ids append value `"$id`"")
}

# ---------------------------------------------------------------- 敵(ステータス・耐性・命中時バフ・装備ドロップ・ギミック・素材のドロップ)
# 命中時バフ: 「バフのid 段数 確率%; …」(確率は省くと必ず)。{id,stacks,chance?} をカンマでつないで返す
function Parse-HitBuffs($tab, $n, [string]$text) {
  $buffs = New-Object System.Collections.Generic.List[string]
  foreach ($part in ($text -split ';')) {
    $p = $part.Trim(); if ($p -eq '') { continue }
    $tk = @($p -split '\s+')
    if ($tk.Count -lt 2 -or $tk.Count -gt 3) { Add-Err $tab $n "「命中時バフ」の「$p」は「バフのid 段数 確率%」の形で書いてください(例: poison 1 50)"; continue }
    if ($BuffIds -notcontains $tk[0]) { Add-Err $tab $n "「命中時バフ」のバフ「$($tk[0])」が init/asset/buff/buffs にありません"; continue }
    if (-not (Check-Int $tab $n '命中時バフの段数' $tk[1] 1)) { continue }
    $b = "{id:`"$($tk[0])`",stacks:$($tk[1])"
    if ($tk.Count -eq 3) { if (-not (Check-Int $tab $n '命中時バフの確率' $tk[2] 1)) { continue }; $b += ",chance:$($tk[2])" }
    $buffs.Add("$b}")
  }
  return ($buffs -join ',')
}
# 「敵のアクション技」に行のある敵(その敵の射程・予兆・範囲は技から決まる)
$EnemyMoveOwners = @($data.enemy_action_moves | ForEach-Object { Cell $_ '敵' })

$buffsBody = Read-Fn 'init\asset\buff\buffs.mcfunction'
$BuffIds = @([regex]::Matches($buffsBody, 'asset\.buff\.types append value \{id:"([a-z_]+)"') | ForEach-Object { $_.Groups[1].Value })
# バフの表示名(id => label)。アドバンスメントの説明文でバフidをそのまま出さないために使う
$AdvBuffLabels = @{}
foreach ($m in [regex]::Matches($buffsBody, 'asset\.buff\.types append value \{id:"([a-z_]+)",label:"([^"]*)"')) { $AdvBuffLabels[$m.Groups[1].Value] = $m.Groups[2].Value }
# ギミック: battle/enemy_ai/gimmick/<id>.mcfunction があるもの(サブフォルダは補助の関数なので数えない)。
# 必要な params はその関数の $(…) から読む。「攻撃する(当たればバフを付ける)」だけの技は「敵の技」タブの行から同じフォルダに関数を作る
$GimmickParams = @{}
foreach ($f in Get-ChildItem (Join-Path $fnRoot 'battle\enemy_ai\gimmick') -Filter *.mcfunction) {
  $body = [IO.File]::ReadAllText($f.FullName, [Text.Encoding]::UTF8)
  if (-not $body.Contains($Header)) { $GimmickParams[$f.BaseName] = Macro-Args $body }
}
$enemyMoves = [ordered]@{}
foreach ($r in $data.enemy_moves) {
  $tab = $Tabs.enemy_moves; $n = $r.__row; $id = Cell $r 'id'; $label = Cell $r '名前'; $target = Cell $r '対象'; $buff = Cell $r '命中時バフ'
  if (-not (Check-Id $tab $n 'id' $id)) { continue }
  if ($enemyMoves.Contains($id)) { Add-Err $tab $n "id「$id」が重複しています"; continue }
  if ($GimmickParams.ContainsKey($id)) { Add-Err $tab $n "id「$id」は手で書いた関数 battle/enemy_ai/gimmick/$id.mcfunction と重なっています"; continue }
  if ($label -eq '') { Add-Err $tab $n '「名前」は必須です' }
  if (@('one', 'all') -cnotcontains $target) { Add-Err $tab $n "「対象」($target) は one / all のどちらかにしてください" }
  if (@('', 'あり') -cnotcontains $buff) { Add-Err $tab $n "「命中時バフ」($buff) は あり か空にしてください(どのバフかは「敵のギミック」の params)" }
  $enemyMoves[$id] = @{ label = $label; target = $target; buff = ($buff -ne '') }
}
foreach ($id in $enemyMoves.Keys) { $GimmickParams[$id] = if ($enemyMoves[$id].buff) { @('element', 'power', 'buff', 'stacks') } else { @('element', 'power') } }
# ギミックの params のうち、値を確かめるもの
$ElementIds = @($DamageCols.Values)
$GimmickTargets = @('one','all')
# 表示の単位で書き、×100して内部の値にする列
$EnemyStatCols = [ordered]@{ 'HP' = 'hp'; 'MP' = 'mp'; '攻撃' = 'atk'; '防御' = 'def'; '防御係数' = 'coef'; '会心率' = 'crit_rate'; '会心ダメージ' = 'crit_damage' }
$ResistCols = [ordered]@{ '物理耐性' = 'physics'; '火耐性' = 'fire'; '水耐性' = 'water'; '木耐性' = 'wood'; '金耐性' = 'metal'; '土耐性' = 'earth' }

# 敵のレベル成長: 1レベルごとに元の値の何%を足すか(全部の敵に共通。test:asset/enemy/load が ×(レベル−1) する)。
# 敵ごとの growth に写して出すので、敵ごとに上書きしたくなったら「敵」タブに列を足してここで差し替えればよい
$EnemyGrowthCols = [ordered]@{ 'HP' = 'hp'; 'MP' = 'mp'; '攻撃' = 'atk'; '防御' = 'def'; '経験値' = 'exp'; 'バニラ経験値' = 'vexp' }
$EnemyLevelMax = 100
$enemyGrowth = [ordered]@{}
foreach ($r in $data.enemy_growth) {
  $tab = $Tabs.enemy_growth; $n = $r.__row
  $s = Cell $r 'ステータス'; $v = Cell $r '割合'
  if (-not $EnemyGrowthCols.Contains($s)) { Add-Err $tab $n "ステータス「$s」は $(@($EnemyGrowthCols.Keys) -join ' / ') のどれかにしてください"; continue }
  $k = $EnemyGrowthCols[$s]
  if ($enemyGrowth.Contains($k)) { Add-Err $tab $n "ステータス「$s」が重複しています"; continue }
  if (-not (Check-Int $tab $n '割合' $v 0)) { continue }
  # 最大レベルでの倍率(100+割合×99 %)が big/mul_pct の上限 200000% を超えない
  if ([int]$v -gt 2000) { Add-Err $tab $n "「割合」($v) は2000以下にしてください"; continue }
  $enemyGrowth[$k] = $v
}
foreach ($s in $EnemyGrowthCols.Keys) { if (-not $enemyGrowth.Contains($EnemyGrowthCols[$s])) { Add-Err $Tabs.enemy_growth 0 "ステータス「$s」の行がありません" } }
$enemyGrowthSnbt = @($enemyGrowth.Keys | ForEach-Object { "$($_):$($enemyGrowth[$_])" }) -join ','

$enemies = [ordered]@{}
foreach ($r in $data.enemies) {
  $tab = $Tabs.enemies; $n = $r.__row
  $id = Cell $r 'id'
  if (-not (Check-Id $tab $n 'id' $id)) { continue }
  if ($enemies.Contains($id)) { Add-Err $tab $n "id「$id」が重複しています"; continue }
  # 見た目: エンティティのid(空ならアーマースタンド)。test:asset/enemy/summon が NoAI・消えない・ドロップなしで出す
  $ent = Cell $r '見た目'
  if ($ent -ne '' -and $ent -notmatch '^([a-z0-9_.-]+:)?[a-z0-9_./-]+$') { Add-Err $tab $n "「見た目」($ent) はエンティティのid(例: zombie)にしてください"; $ent = '' }
  if ($ent -ne '' -and $ent -notmatch ':') { $ent = "minecraft:$ent" }
  $e = @{ entity = $ent; name = (Cell $r '名前'); color = (Cell $r '色'); gimmicks = (New-Object System.Collections.Generic.List[string]); gids = (New-Object System.Collections.Generic.List[string]); row = $n; drops = (New-Object System.Collections.Generic.List[object]) }

  $stats = New-Object System.Collections.Generic.List[string]
  foreach ($col in $EnemyStatCols.Keys) {
    $v = Cell $r $col
    if ($v -eq '') { if ($col -eq 'HP') { Add-Err $tab $n '「HP」が空です'; continue }; $v = '0' }
    # 負の係数では damage/def_rate の通過倍率が正しく出ない
    if ($col -eq '防御係数' -and $v -match '^\s*-') { Add-Err $tab $n "「防御係数」($v) は0以上にしてください"; continue }
    $key = $EnemyStatCols[$col]; $iv = To-Internal $tab $n $col $v
    # HP・MP の列は最大値(hp_max・mp_max)なので、最大値が大きな数ならこれも組にする
    if ($BigStats -contains $key -or $BigStats -contains "$($key)_max") { $b = Split-Big $tab $n $col $iv; $stats.Add("$($key):{hi:$($b.hi),lo:$($b.lo)}") }
    else { $stats.Add("$($key):$iv") }
  }
  $exp = Cell $r '経験値'; if ($exp -eq '') { $exp = '0' }
  if (Check-Int $tab $n '経験値' $exp 0) { $stats.Add("exp:$exp") }
  # バニラの経験値(ポイント)。倒した人全員がそのまま受け取り、エンチャントなどの費用に使う
  $vexp = Cell $r 'バニラ経験値'; if ($vexp -eq '') { $vexp = '0' }
  if (Check-Int $tab $n 'バニラ経験値' $vexp 0) { $stats.Add("vexp:$vexp") }
  # 経験値は普通の整数なので、最大レベルの倍率を掛けても32bitに収まること
  foreach ($c in @(@{ col = '経験値'; v = $exp; k = 'exp' }, @{ col = 'バニラ経験値'; v = $vexp; k = 'vexp' })) {
    if ($c.v -match '^\d+$' -and $enemyGrowth.Contains($c.k) -and [long]$c.v * (100 + [long]$enemyGrowth[$c.k] * ($EnemyLevelMax - 1)) -gt [int]::MaxValue) { Add-Err $tab $n "「$($c.col)」($($c.v)) はレベル$EnemyLevelMax で桁があふれます" }
  }
  $e.stats = $stats -join ','

  # 攻撃属性: 物理/火/水/木/金/土(空なら物理)
  $el = Cell $r '攻撃属性'; if ($el -eq '') { $el = '物理' }
  if (-not $DamageCols.Contains($el)) { Add-Err $tab $n "「攻撃属性」($el) は $(@($DamageCols.Keys) -join ' / ') のどれかにしてください"; $el = '物理' }
  $e.element = $DamageCols[$el]

  $resist = New-Object System.Collections.Generic.List[string]
  foreach ($col in $ResistCols.Keys) {
    $v = Cell $r $col; if ($v -eq '') { $v = '0' }
    if (Check-Int $tab $n $col $v -1000) { $resist.Add("$($ResistCols[$col]):$v") }
  }
  $e.resist = $resist -join ','

  $field = Cell $r 'フィールドAI'
  if ($field -ne '' -and $field -ne '1') { Add-Err $tab $n "「フィールドAI」($field) は 1 か空にしてください" }
  $e.field = ($field -eq '1')
  # 復活時間: 湧き場所(test:spawn/)で倒されてから次が出るまでの秒。空なら30
  $e.respawn = Cell $r '復活時間'; if ($e.respawn -eq '') { $e.respawn = '30' }
  if (-not (Check-Int $tab $n '復活時間' $e.respawn 1)) { $e.respawn = '30' }
  # アクションAI(test:action で追って、予兆のあとに攻撃する。test:action_ai/)。1 なら下の6列がいる
  $act = Cell $r 'アクションAI'
  if ($act -ne '' -and $act -ne '1') { Add-Err $tab $n "「アクションAI」($act) は 1 か空にしてください" }
  $e.action = ''
  if ($act -eq '1') {
    $inv = [Globalization.CultureInfo]::InvariantCulture
    $num = @{}
    $hasMoves = $EnemyMoveOwners -contains $id
    $cols = if ($hasMoves) { @('追う距離','攻撃の間隔','移動の速さ') } else { @('追う距離','射程','攻撃の間隔','移動の速さ') }
    foreach ($c in $cols) {
      $v = Cell $r $c
      if ($v -notmatch '^\d+(\.\d+)?$' -or [double]::Parse($v, $inv) -le 0) { Add-Err $tab $n "「$c」($v) は0より大きい数にしてください"; $v = '1' }
      $num[$c] = [double]::Parse($v, $inv)
    }
    if ($hasMoves) { $num['射程'] = 0.0; $wu = '1'; $rad = '0' } else {
      $wu = Cell $r '予兆'; if (-not (Check-Int $tab $n '予兆' $wu 1)) { $wu = '1' }
      $rad = Cell $r '範囲'; if ($rad -eq '') { $rad = '0' }; if (-not (Check-Int $tab $n '範囲' $rad 0)) { $rad = '0' }
    }
    # 攻撃の間隔は秒で書き、tick に直す。歩き回る速さは移動の速さの半分
    $ticks = [int][Math]::Round($num['攻撃の間隔'] * 20)
    $e.action = "chase:$($num['追う距離'].ToString($inv)),range:$($num['射程'].ToString($inv)),interval:$ticks,windup:$wu,radius:$rad,speed:$($num['移動の速さ'].ToString($inv)),wander:$(($num['移動の速さ'] / 2).ToString($inv))"
    $e.moves = New-Object System.Collections.Generic.List[object]
  }
  $e.defend = Cell $r '防御の重み'
  # ボス: 1 ならボスバーを出し(test:boss/)、その戦闘からは逃げられない(test:battle/action/flee)
  $boss = Cell $r 'ボス'
  if ($boss -ne '' -and $boss -ne '1') { Add-Err $tab $n "「ボス」($boss) は 1 か空にしてください" }
  $e.boss = ($boss -eq '1')
  # 行動回数: ターン制で1手番に何回動くか(空なら1。test:battle/turn/enemy_again)
  $e.actions = Cell $r '行動回数'; if ($e.actions -eq '') { $e.actions = '1' }
  if (-not (Check-Int $tab $n '行動回数' $e.actions 1)) { $e.actions = '1' }
  elseif ([int]$e.actions -gt 5) { Add-Err $tab $n "「行動回数」($($e.actions)) は5以下にしてください"; $e.actions = '1' }
  # 行動パターン: ターン制で抽選せず、この順に繰り返す(test:battle/enemy_ai/pattern)。中身は下でギミックを読んだあとに確かめる
  $e.pattern = @(((Cell $r '行動パターン') -split ';') | ForEach-Object { $_.Trim() } | Where-Object { $_ -ne '' })
  if ($e.defend -ne '') { [void](Check-Int $tab $n '防御の重み' $e.defend 0) }

  $e.buffs = Parse-HitBuffs $tab $n (Cell $r '命中時バフ')

  # 装備ドロップ: 「装備のid=確率%; …」
  $edrops = New-Object System.Collections.Generic.List[string]
  $ed = Parse-Pairs $tab $n '装備ドロップ' (Cell $r '装備ドロップ') ';'
  foreach ($k in $ed.Keys) {
    if (-not $equipIds.ContainsKey($k)) { Add-Err $tab $n "「装備ドロップ」の装備「$k」が「防具」タブにありません"; continue }
    Check-Num $tab $n '装備ドロップ' $ed[$k] $true
    $edrops.Add("{id:`"$k`",chance:$($ed[$k])}")
  }
  $e.edrops = $edrops -join ','
  $enemies[$id] = $e
}

foreach ($r in $data.enemy_gimmicks) {
  $tab = $Tabs.enemy_gimmicks; $n = $r.__row
  $eid = Cell $r '敵'; $gid = Cell $r 'id'
  if (-not $enemies.Contains($eid)) { Add-Err $tab $n "敵「$eid」が「敵」タブにありません"; continue }
  if (-not $GimmickParams.ContainsKey($gid)) { Add-Err $tab $n "ギミック「$gid」が「敵の技」タブにも battle/enemy_ai/gimmick/ の関数にもありません(今あるもの: $(@($GimmickParams.Keys) -join ' / '))"; continue }
  $w = Cell $r '重み'; $hb = Cell $r 'HP以下'; $cd = Cell $r 'クールダウン'
  if ($hb -eq '') { $hb = '100' }
  if (-not (Check-Int $tab $n '重み' $w 1)) { continue }
  if (-not (Check-Int $tab $n 'HP以下' $hb 0)) { continue }

  # params: 「キー=値; …」。ギミックの関数の $(…) がすべて要る。値はそのまま(内部の値)
  $params = Parse-Pairs $tab $n 'params' (Cell $r 'params') ';'
  foreach ($need in $GimmickParams[$gid]) { if (-not $params.Contains($need)) { Add-Err $tab $n "ギミック「$gid」には params の $need が必要です" } }
  if ($params.Contains('buff') -and $BuffIds -notcontains $params['buff']) { Add-Err $tab $n "params の buff「$($params['buff'])」が init/asset/buff/buffs にありません" }
  if ($params.Contains('element') -and $ElementIds -notcontains $params['element']) { Add-Err $tab $n "params の element「$($params['element'])」は $($ElementIds -join ' / ') のどれかにしてください" }
  if ($params.Contains('target') -and $GimmickTargets -notcontains $params['target']) { Add-Err $tab $n "params の target「$($params['target'])」は $($GimmickTargets -join ' / ') のどちらかにしてください" }
  foreach ($k in @('stacks','power','percent','chance')) { if ($params.Contains($k)) { [void](Check-Int $tab $n "params の $k" $params[$k] 1) } }
  $ps = @($params.Keys | ForEach-Object { "$($_):$(Snbt-Value $params[$_])" }) -join ','

  $g = "{id:`"$gid`",weight:$w,hp_below:$hb"
  if ($cd -ne '') { if (-not (Check-Int $tab $n 'クールダウン' $cd 0)) { continue }; $g += ",cooldown:$cd" }
  $g += ",params:{$ps}"
  $enemies[$eid].gimmicks.Add("$g}")
  $enemies[$eid].gids.Add($gid)
}

# 行動パターンの手は attack / defend か、その敵の「敵のギミック」の id
foreach ($id in $enemies.Keys) {
  $e = $enemies[$id]
  foreach ($s in $e.pattern) {
    if (@('attack','defend') -cnotcontains $s -and -not $e.gids.Contains($s)) { Add-Err $Tabs.enemies $e.row "「行動パターン」の「$s」は attack / defend か、この敵の「敵のギミック」の id にしてください" }
  }
}

# 敵のアクション技: test:action で距離により選ぶ技(test:action_ai/move/)。射程の短い順に並べ、一番近い人に届く最初の技を使う
foreach ($r in $data.enemy_action_moves) {
  $tab = $Tabs.enemy_action_moves; $n = $r.__row
  $eid = Cell $r '敵'; $mid = Cell $r 'id'; $shape = Cell $r '形'
  if (-not $enemies.Contains($eid)) { Add-Err $tab $n "敵「$eid」が「敵」タブにありません"; continue }
  if ($enemies[$eid].action -eq '') { Add-Err $tab $n "敵「$eid」の「アクションAI」を 1 にしてください"; continue }
  if ($mid -notmatch '^[a-z0-9_]+$') { Add-Err $tab $n "id「$mid」は英小文字・数字・_ にしてください"; continue }
  if (@('one','ring','cone') -cnotcontains $shape) { Add-Err $tab $n "「形」($shape) は one / ring / cone のどれかにしてください"; continue }
  $inv = [Globalization.CultureInfo]::InvariantCulture
  $rg = Cell $r '射程'
  if ($rg -notmatch '^\d+(\.\d+)?$' -or [double]::Parse($rg, $inv) -le 0) { Add-Err $tab $n "「射程」($rg) は0より大きい数にしてください"; continue }
  $wu = Cell $r '予兆'; if (-not (Check-Int $tab $n '予兆' $wu 1)) { continue }
  $pw = Cell $r '威力'; if (-not (Check-Int $tab $n '威力' $pw 1)) { continue }
  $ang = Cell $r '角度'
  if ($shape -eq 'cone') { if (-not (Check-Int $tab $n '角度' $ang 1)) { continue }; if ([int]$ang -gt 360) { Add-Err $tab $n "「角度」($ang) は360以下にしてください"; continue } }
  elseif ($ang -ne '') { Add-Err $tab $n "「角度」は形が cone のときだけ書いてください"; continue }
  $rv = [double]::Parse($rg, $inv)
  $half = if ($shape -eq 'cone') { [int]$ang / 2 } else { 0 }
  $hb = Parse-HitBuffs $tab $n (Cell $r '命中時バフ')
  $m = "{id:`"$mid`",shape:`"$shape`",range:$($rv.ToString($inv)),windup:$wu,half:$($half.ToString($inv)),mid:$(($rv / 2).ToString($inv)),power:$pw,buffs:[$hb]}"
  $enemies[$eid].moves.Add(@{ range = $rv; snbt = $m })
}
foreach ($id in $enemies.Keys) {
  $e = $enemies[$id]
  if ($e.action -ne '' -and ($EnemyMoveOwners -contains $id) -and $e.moves.Count -eq 0) { Add-Err $Tabs.enemies $e.row "敵「$id」の技がひとつも読めませんでした" }
  if ($e.action -eq '' -or $e.moves.Count -eq 0) { continue }
  $sorted = @($e.moves | Sort-Object { $_.range })
  $inv = [Globalization.CultureInfo]::InvariantCulture
  $e.action = $e.action -replace 'range:[^,]*', "range:$($sorted[-1].range.ToString($inv))"
  $e.action += ",moves:[$(@($sorted | ForEach-Object { $_.snbt }) -join ',')]"
}

foreach ($r in $data.enemy_drops) {
  $tab = $Tabs.enemy_drops; $n = $r.__row
  $eid = Cell $r '敵'; $mat = Cell $r '素材'; $min = Cell $r '最小'; $max = Cell $r '最大'
  if (-not $enemies.Contains($eid)) { Add-Err $tab $n "敵「$eid」が「敵」タブにありません"; continue }
  if (-not $materials.Contains($mat)) { Add-Err $tab $n "素材「$mat」が「アイテム」タブにありません"; continue }
  if (-not (Check-Int $tab $n '最小' $min 0)) { continue }
  if (-not (Check-Int $tab $n '最大' $max 1)) { continue }
  if ([int]$min -gt [int]$max) { Add-Err $tab $n "「最小」($min) が「最大」($max) より大きいです"; continue }
  if (-not (Check-MaxDrop $tab $n $max)) { continue }
  $enemies[$eid].drops.Add(@{ mat = $mat; min = $min; max = $max })
}

# 祭壇: 捧げ物を投げ込むと敵を呼ぶ湧き場所(test:altar/)。追加の捧げ物は1個ごとに敵のレベルを上げる
$altarDecls = New-Object System.Collections.Generic.List[string]
$altarDecls.Add('data modify storage test: asset.altar set value {}')
$altarDecls.Add('data modify storage test: asset.altar_ids set value []')
$altarUses = @()
$altarSeen = @{}
foreach ($r in $data.altars) {
  $tab = $Tabs.altars; $n = $r.__row
  $id = Cell $r 'id'; $name = Cell $r '名前'; $eid = Cell $r '敵'
  if (-not (Check-Id $tab $n 'id' $id)) { continue }
  if ($altarSeen.ContainsKey($id)) { Add-Err $tab $n "id「$id」が重複しています"; continue }
  $altarSeen[$id] = $true
  if ($name -eq '') { Add-Err $tab $n '「名前」が空です'; continue }
  if (-not $enemies.Contains($eid)) { Add-Err $tab $n "敵「$eid」が「敵」タブにありません"; continue }
  $lists = @{}; $bad = $false
  foreach ($c in @('捧げ物', '追加の捧げ物')) {
    Check-NoDupKeys $tab $n $c (Cell $r $c) ';'
    $lists[$c] = Parse-Pairs $tab $n $c (Cell $r $c) ';'
    foreach ($k in $lists[$c].Keys) {
      if (-not $materials.Contains($k)) { Add-Err $tab $n "「$c」の素材「$k」が「アイテム」タブにありません"; $bad = $true }
      if (-not (Check-Int $tab $n "$c の $k" $lists[$c][$k] 1)) { $bad = $true }
    }
  }
  if ($lists['捧げ物'].Count -ne 1) { Add-Err $tab $n '「捧げ物」は 素材=個数 を1つだけ書いてください'; continue }
  $main = @($lists['捧げ物'].Keys)[0]
  if ($lists['追加の捧げ物'].Contains($main)) { Add-Err $tab $n "「追加の捧げ物」に「捧げ物」と同じ素材($main)があります"; $bad = $true }
  if ($bad) { continue }
  $extra = @($lists['追加の捧げ物'].Keys | ForEach-Object { "{id:`"$_`",lv:$($lists['追加の捧げ物'][$_])}" }) -join ','
  $altarDecls.Add("data modify storage test: asset.altar.$id set value {name:`"$(Esc $name)`",enemy:`"$eid`",main:{id:`"$main`",name:`"$(Esc $materials[$main].name)`",n:$($lists['捧げ物'][$main])},extra:[$extra]}")
  $altarDecls.Add("data modify storage test: asset.altar_ids append value `"$id`"")
  foreach ($k in @($main) + @($lists['追加の捧げ物'].Keys)) { $altarUses += @{ mat = $k; name = $name } }
}

$enemyDecls = New-Object System.Collections.Generic.List[string]
foreach ($id in $enemies.Keys) {
  $e = $enemies[$id]
  $parts = New-Object System.Collections.Generic.List[string]
  if ($e.name -ne '') {
    $nm = "name:{text:`"$(Esc $e.name)`""
    if ($e.color -ne '') { $nm += ",color:`"$($e.color)`"" }
    $parts.Add("$nm}")
  }
  if ($e.entity -ne '') { $parts.Add("entity:`"$($e.entity)`"") }
  $parts.Add("stats:{$($e.stats)}")
  $parts.Add("respawn:$($e.respawn)")
  $parts.Add("growth:{$enemyGrowthSnbt}")
  $parts.Add("resist:{$($e.resist)}")
  $dp = New-Object System.Collections.Generic.List[string]
  $dp.Add("attack_element:`"$($e.element)`"")
  if ($e.buffs -ne '') { $dp.Add("buff_on_hit:[$($e.buffs)]") }
  # 素材のドロップ: 1行が1回の抽選(test:battle/reward/grant が rng/roll で最小〜最大個を決める)。
  # ルートテーブルは使わない(抽選を rng/roll に通すため)
  $mdrops = New-Object System.Collections.Generic.List[string]
  foreach ($d in $e.drops) { $mdrops.Add("{id:`"$($d.mat)`",min:$($d.min),max:$($d.max)}") }
  if ($mdrops.Count -gt 0) { $dp.Add("material_drops:[$($mdrops -join ',')]") }
  if ($e.edrops -ne '') { $dp.Add("equip_drops:[$($e.edrops)]") }
  if ($e.field) { $dp.Add('ai_field_enabled:1b') }
  if ($e.boss) { $dp.Add('boss:1b') }
  if ([int]$e.actions -gt 1) { $dp.Add("actions:$($e.actions)") }
  if ($e.action -ne '') { $dp.Add("ai_action:{$($e.action)}") }
  $ai = New-Object System.Collections.Generic.List[string]
  # 行動パターンのある敵で、パターンに無いギミックは割り込み(interrupt:1b、test:battle/enemy_ai/interrupt)
  $gs = @(for ($i = 0; $i -lt $e.gimmicks.Count; $i++) { $g = $e.gimmicks[$i]; if ($e.pattern.Count -gt 0 -and $e.pattern -cnotcontains $e.gids[$i]) { $g.Substring(0, $g.Length - 1) + ',interrupt:1b}' } else { $g } })
  if ($gs.Count -gt 0) { $ai.Add("gimmicks:[$($gs -join ',')]") }
  if ($e.defend -ne '') { $ai.Add("defend_weight:$($e.defend)") }
  if ($e.pattern.Count -gt 0) { $pat = @($e.pattern | ForEach-Object { '"' + $_ + '"' }) -join ','; $ai.Add("pattern:[$pat]") }
  if ($ai.Count -gt 0) { $dp.Add("ai:{$($ai -join ',')}") }
  $parts.Add("data:{$($dp -join ',')}")
  $enemyDecls.Add("data modify storage test: asset.enemy.$id set value {$($parts -join ',')}")
  $enemyDecls.Add("data modify storage test: asset.enemy_ids append value `"$id`"")
}

# ---------------------------------------------------------------- 職業(前提・経験値・成長)と職業スキル

$JobStats = @([regex]::Matches((Read-Fn 'init\scoreboard.mcfunction'), 'test\.job_bonus\.([a-z_]+)(?:\.hi)? dummy') | ForEach-Object { $_.Groups[1].Value })
$SkillParams = @{}
foreach ($f in Get-ChildItem (Join-Path $fnRoot 'job\skill\handler') -Filter *.mcfunction) { $SkillParams[$f.BaseName] = Macro-Args ([IO.File]::ReadAllText($f.FullName, [Text.Encoding]::UTF8)) }
# ユニークスキル(発動しないパッシブ。取ると job/skill/passive/<種類> が効果を立てる)
$PassiveParams = @{}
foreach ($f in Get-ChildItem (Join-Path $fnRoot 'job\skill\passive') -Filter *.mcfunction) { $PassiveParams[$f.BaseName] = Macro-Args ([IO.File]::ReadAllText($f.FullName, [Text.Encoding]::UTF8)) }

function Check-PassiveParams($tab, $n, $kind, $params) {
  foreach ($need in $PassiveParams[$kind]) { if (-not $params.Contains($need)) { Add-Err $tab $n "種類「$kind」には params の $need が必要です" } }
  if ($kind -ceq 'stat_scale') {
    foreach ($sk in @('from','to')) {
      if ($params.Contains($sk) -and $JobStats -notcontains $params[$sk]) {
        Add-Err $tab $n "種類「stat_scale」の params.$sk ($($params[$sk])) は使えるステータスではありません(使えるもの: $($JobStats -join ' / '))"
      }
    }
    if ($params.Contains('rate') -and (Check-Int $tab $n 'params の rate' $params['rate'] 1)) {
      if ([long]$params['rate'] -gt 200000) { Add-Err $tab $n "「params の rate」($($params['rate'])) は 200000 以下にしてください" }
    }
  }
  if ($kind -ceq 'stat_zero' -and $params.Contains('stat') -and $JobStats -notcontains $params['stat']) {
    Add-Err $tab $n "種類「stat_zero」の params.stat ($($params['stat'])) は使えるステータスではありません(使えるもの: $($JobStats -join ' / '))"
  }
  if ($kind -ceq 'shield_aura') {
    foreach ($sk in @('crit_damage','effect_damage')) {
      if ($params.Contains($sk) -and (Check-Int $tab $n "params の $sk" $params[$sk] 0)) {
        if ([long]$params[$sk] -gt 100000) { Add-Err $tab $n "「params の $sk」($($params[$sk])) は 100000 以下にしてください" }
      }
    }
  }
  if ($kind -ceq 'blood_cost') {
    if ($params.Contains('rate') -and (Check-Int $tab $n 'params の rate' $params['rate'] 1)) {
      if ([long]$params['rate'] -gt 200000) { Add-Err $tab $n "「params の rate」($($params['rate'])) は 200000 以下にしてください" }
    }
  }
}

# 複合ユニークスキル(「ユニークスキル効果」タブ: 基本部品 job/skill/passive/<効果> を複数まとめた種類)
$CompositePassives = [ordered]@{}
foreach ($r in $data.job_passive_effects) {
  $tab = $Tabs.job_passive_effects; $n = $r.__row
  $ckind = Cell $r '種類'; $eff = Cell $r '効果'
  if (-not (Check-Id $tab $n '種類' $ckind)) { continue }
  if ($ckind -ceq 'stat_bonus' -or $ckind -ceq 'magic' -or (@($PassiveParams.Keys) -ccontains $ckind) -or (@($SkillParams.Keys) -ccontains $ckind)) {
    Add-Err $tab $n "種類「$ckind」は既存の基本部品・スキル種類と同じ名前なので使えません"; continue
  }
  if (@($PassiveParams.Keys) -cnotcontains $eff) {
    Add-Err $tab $n "効果「$eff」の基本部品 job/skill/passive/$eff.mcfunction がありません(使えるもの: $(@($PassiveParams.Keys) -join ' / '))"; continue
  }
  $ep = Parse-Pairs $tab $n 'params' (Cell $r 'params') ';'
  Check-PassiveParams $tab $n $eff $ep
  $eps = @($ep.Keys | ForEach-Object { "$($_):$(Snbt-Value $ep[$_])" }) -join ','
  if (-not $CompositePassives.Contains($ckind)) { $CompositePassives[$ckind] = New-Object System.Collections.Generic.List[string] }
  $CompositePassives[$ckind].Add("{kind:`"$eff`",params:{$eps}}")
}

$jobs = [ordered]@{}
foreach ($r in $data.jobs) {
  $tab = $Tabs.jobs; $n = $r.__row
  $id = Cell $r 'id'
  if (-not (Check-Id $tab $n 'id' $id)) { continue }
  if ($jobs.Contains($id)) { Add-Err $tab $n "id「$id」が重複しています"; continue }
  $label = Cell $r '名前'; $color = Cell $r '色'; $coef = Cell $r '経験値係数'
  if ($label -eq '' -or $color -eq '') { Add-Err $tab $n '「名前」「色」は空にできません' }
  # 経験値係数が0だと必要経験値が0になり、レベルアップが止まらなくなる
  [void](Check-Int $tab $n '経験値係数' $coef 1)
  $growth = New-Object System.Collections.Generic.List[string]
  $gp = Parse-Pairs $tab $n '成長' (Cell $r '成長') ';'
  foreach ($k in $gp.Keys) {
    if ($JobStats -notcontains $k) { Add-Err $tab $n "「成長」の $k は職業で伸ばせるステータスではありません(使えるもの: $($JobStats -join ' / '))"; continue }
    $growth.Add("{stat:`"$k`",amount:$(To-Internal $tab $n '成長' $gp[$k])}")
  }
  # 前提: 職業=レベル と research:<研究id> を ; で並べる(研究は「研究」タブを読んだあとで確かめる)
  $reqParts = @(((Cell $r '前提') -split ';') | ForEach-Object { $_.Trim() } | Where-Object { $_ -ne '' })
  $reqRes = @($reqParts | Where-Object { $_ -like 'research:*' } | ForEach-Object { $_.Substring(9).Trim() })
  $reqJobText = (@($reqParts | Where-Object { $_ -notlike 'research:*' }) -join ';')
  $jobs[$id] = @{ row = $n; desc = (Cell $r '説明'); label = $label; color = $color; coef = $coef; growth = ($growth -join ','); requires = (Parse-Pairs $tab $n '前提' $reqJobText ';'); research = $reqRes; conflicts = [System.Collections.Generic.List[string]]@(((Cell $r '競合') -split ';') | ForEach-Object { $_.Trim() } | Where-Object { $_ -ne '' }); skills = [ordered]@{} }
}
foreach ($jid in $jobs.Keys) {
  foreach ($k in $jobs[$jid].requires.Keys) {
    if (-not $jobs.Contains($k)) { Add-Err $Tabs.jobs $jobs[$jid].row "「前提」の職業「$k」が「職業」タブにありません" }
    [void](Check-Int $Tabs.jobs $jobs[$jid].row '前提のレベル' $jobs[$jid].requires[$k] 1)
  }
}
# 競合: 片方に書けば両方向に効く(相手の一覧にも足す)
foreach ($jid in @($jobs.Keys)) {
  foreach ($k in @($jobs[$jid].conflicts)) {
    if ($k -eq $jid) { Add-Err $Tabs.jobs $jobs[$jid].row "「競合」に自分の id「$k」は書けません"; continue }
    if (-not $jobs.Contains($k)) { Add-Err $Tabs.jobs $jobs[$jid].row "「競合」の職業「$k」が「職業」タブにありません"; continue }
    if (-not $jobs[$k].conflicts.Contains($jid)) { $jobs[$k].conflicts.Add($jid) }
  }
}
$pendingMagicRefs = New-Object System.Collections.Generic.List[object]
$skillDesc = @{}
foreach ($r in $data.job_skills) {
  $tab = $Tabs.job_skills; $n = $r.__row
  $jid = Cell $r '職業'; $id = Cell $r 'id'
  if (-not $jobs.Contains($jid)) { Add-Err $tab $n "職業「$jid」が「職業」タブにありません"; continue }
  if (-not (Check-Id $tab $n 'id' $id)) { continue }
  if ($jobs[$jid].skills.Contains($id)) { Add-Err $tab $n "職業「$jid」のスキル「$id」が重複しています"; continue }
  # 説明(任意の列): Dialog でボタンにポインタを重ねたときに、条件の上に出す
  $skillDesc["$jid/$id"] = Cell $r '説明'
  $label = Cell $r '名前'; $lv = Cell $r '必要レベル'; $cost = Cell $r 'コスト'; $kind = Cell $r '種類'
  if ($label -eq '') { Add-Err $tab $n '「名前」が空です' }
  [void](Check-Int $tab $n '必要レベル' $lv 1)
  [void](Check-Int $tab $n 'コスト' $cost 0)
  $reqs = @(((Cell $r '前提スキル') -split ';') | ForEach-Object { $_.Trim() } | Where-Object { $_ -ne '' })
  # パッシブ(stat_bonus): 取ると常にステータスが上がる。発動しないのでハンドラは無く、params は「ステータス=増加量」(表示の単位)
  if ($kind -eq 'stat_bonus') {
    $bonus = New-Object System.Collections.Generic.List[string]
    $lore = New-Object System.Collections.Generic.List[string]
    $bp = Parse-Pairs $tab $n 'params' (Cell $r 'params') ';'
    if ($bp.Count -eq 0) { Add-Err $tab $n '種類「stat_bonus」の params が空です(例: atk=5; hp_max=20)' }
    foreach ($k in $bp.Keys) {
      $raw = $bp[$k]
      if ($JobStats -notcontains $k) { Add-Err $tab $n "params の $k は職業で伸ばせるステータスではありません(使えるもの: $($JobStats -join ' / '))"; continue }
      if ($raw -match $NumPattern -and [decimal]::Parse($raw, [Globalization.CultureInfo]::InvariantCulture) -le 0) { Add-Err $tab $n "params の $k ($raw) は0より大きくしてください"; continue }
      $bonus.Add("{stat:`"$k`",amount:$(To-Internal $tab $n "params の $k" $raw)}")
      # 説明文は装備と同じ「ステータス」タブの <stat>_add の名前・色・単位。その行が無いステータスは id のまま出す
      $d = $StatLabel["$($k)_add"]; if ($null -eq $d) { $d = @{ label = $k; color = 'white'; unit = '' } }
      $lore.Add("{text:`"$(Esc "$($d.label) +$raw$($d.unit)")`",color:`"$($d.color)`",italic:false}")
    }
    $jobs[$jid].skills[$id] = @{ row = $n; reqs = $reqs; snbt = "label:`"$(Esc $label)`",requires_level:$lv,requires_nodes:[REQS],cost:$cost,kind:`"stat_bonus`",bonus:[$($bonus -join ',')],lore:[$($lore -join ',')]"; label = $label; lv = $lv; cost = $cost; kind = $kind; statBonus = $bp }
    continue
  }
  # 種類「magic」: 魔法スキル。params は recipe=<「魔法構成」タブのid> だけで、MPは生成器では持たない(つなぎ済みのレシピをそのまま参照する)
  if ($kind -ceq 'magic') {
    Check-NoDupKeys $tab $n 'params' (Cell $r 'params') ';'
    $mp = Parse-Pairs $tab $n 'params' (Cell $r 'params') ';'
    $mkeys = @($mp.Keys)
    $extra = @($mkeys | Where-Object { $_ -cne 'recipe' })
    if ($extra.Count -gt 0) { Add-Err $tab $n "種類「magic」の params に使えるキーは recipe だけです(余分: $($extra -join ' / '))" }
    $recipeId = ''
    if ($mkeys -cnotcontains 'recipe') {
      Add-Err $tab $n '種類「magic」には params の recipe が必要です'
    } else {
      $recipeId = $mp['recipe']
      if (Check-Id $tab $n 'params の recipe' $recipeId) {
        $pendingMagicRefs.Add(@{ tab = $tab; row = $n; jobId = $jid; skillId = $id; recipeId = $recipeId })
      }
    }
    $jobs[$jid].skills[$id] = @{ row = $n; reqs = $reqs; snbt = "label:`"$(Esc $label)`",requires_level:$lv,requires_nodes:[REQS],cost:$cost,kind:`"magic`",params:{recipe:`"$(Esc $recipeId)`"}"; label = $label; lv = $lv; cost = $cost; kind = $kind; recipeId = $recipeId }
    continue
  }
  if (@($CompositePassives.Keys) -ccontains $kind) {
    if ((Cell $r 'params') -ne '') { Add-Err $tab $n "複合ユニークスキル「$kind」の params は空にしてください(各効果の params は「$($Tabs.job_passive_effects)」タブに書きます)" }
    $jobs[$jid].skills[$id] = @{ row = $n; reqs = $reqs; snbt = "label:`"$(Esc $label)`",requires_level:$lv,requires_nodes:[REQS],cost:$cost,kind:`"$kind`",passive:1b,effects:[$($CompositePassives[$kind] -join ',')]"; label = $label; lv = $lv; cost = $cost; kind = $kind; params = @{} }
    continue
  }
  if (@($PassiveParams.Keys) -ccontains $kind) {
    $params = Parse-Pairs $tab $n 'params' (Cell $r 'params') ';'
    Check-PassiveParams $tab $n $kind $params
    $ps = @($params.Keys | ForEach-Object { "$($_):$(Snbt-Value $params[$_])" }) -join ','
    $jobs[$jid].skills[$id] = @{ row = $n; reqs = $reqs; snbt = "label:`"$(Esc $label)`",requires_level:$lv,requires_nodes:[REQS],cost:$cost,kind:`"$kind`",passive:1b,params:{$ps}"; label = $label; lv = $lv; cost = $cost; kind = $kind; params = $params }
    continue
  }
  if (@($SkillParams.Keys) -cnotcontains $kind) { Add-Err $tab $n "種類「$kind」の関数 job/skill/handler/$kind.mcfunction がありません(今あるもの: $(@($SkillParams.Keys) -join ' / '))"; continue }
  $params = Parse-Pairs $tab $n 'params' (Cell $r 'params') ';'
  foreach ($need in $SkillParams[$kind]) { if (-not $params.Contains($need)) { Add-Err $tab $n "種類「$kind」には params の $need が必要です" } }
  $ps = @($params.Keys | ForEach-Object { "$($_):$(Snbt-Value $params[$_])" }) -join ','
  $jobs[$jid].skills[$id] = @{ row = $n; reqs = $reqs; snbt = "label:`"$(Esc $label)`",requires_level:$lv,requires_nodes:[REQS],cost:$cost,kind:`"$kind`",params:{$ps}"; label = $label; lv = $lv; cost = $cost; kind = $kind; params = $params }
}
$jobDecls = New-Object System.Collections.Generic.List[string]
# 職業・スキルの数に上限は無い(ジョブの Dialog は全部をボタンに並べる)
foreach ($jid in $jobs.Keys) {
  $j = $jobs[$jid]
  $sk = New-Object System.Collections.Generic.List[string]
  foreach ($sid in $j.skills.Keys) {
    $s = $j.skills[$sid]
    foreach ($q in $s.reqs) { if (-not $j.skills.Contains($q)) { Add-Err $Tabs.job_skills $s.row "前提スキル「$q」が職業「$jid」のスキルにありません" } }
    $rq = @($s.reqs | ForEach-Object { "`"$_`"" }) -join ','
    $sk.Add("{id:`"$sid`"," + $s.snbt.Replace('[REQS]', "[$rq]") + (Desc-Field $skillDesc["$jid/$sid"]) + '}')
  }
  $req = @($j.requires.Keys | ForEach-Object { "{job:`"$_`",level:$($j.requires[$_])}" }) -join ','
  $cf = @($j.conflicts | ForEach-Object { '"' + $_ + '"' }) -join ','
  $jobDecls.Add("data modify storage test: asset.job.jobs append value {id:`"$jid`",label:`"$(Esc $j.label)`",color:`"$($j.color)`",requires:[$req],research:[$(@($j.research | ForEach-Object { '{id:"' + $_ + '"}' }) -join ',')],exp_coefficient:$($j.coef),growth:[$($j.growth)],conflicts:[$cf],skills:[$($sk -join ',')]$(Desc-Field $j.desc)}")
}

# ---------------------------------------------------------------- 相(基本の相と、2つを混ぜた相)

# asset.aspects = [{id, label, color, mix:[a, b]?}](表の順。mix があるものは混ぜて作る)、asset.aspect_mix."<a>+<b>" = "<id>"(どちらの順でも引ける)
# 量は人ごとの得点 test.aspect.<id>。得点の項目もここで作る
$TextColors = @('black','dark_blue','dark_green','dark_aqua','dark_red','dark_purple','gold','gray','dark_gray','blue','green','aqua','red','light_purple','yellow','white')
$aspects = [ordered]@{}
$aspectMix = @{}
$aspectDecls = New-Object System.Collections.Generic.List[string]
foreach ($r in $data.aspects) {
  $tab = $Tabs.aspects; $n = $r.__row
  $id = Cell $r 'id'; $name = Cell $r '名前'; $color = Cell $r '色'
  if (-not (Check-Id $tab $n 'id' $id)) { continue }
  if ($aspects.Contains($id)) { Add-Err $tab $n "id「$id」が重複しています"; continue }
  if ($name -eq '') { Add-Err $tab $n '「名前」が空です' }
  if ($TextColors -cnotcontains $color) { Add-Err $tab $n "「色」($color) はありません" }
  $mix = @(Split-Ids (Cell $r '混ぜ方')); $mixText = ''
  if ($mix.Count -gt 0) {
    if ($mix.Count -ne 2 -or $mix[0] -eq $mix[1]) { Add-Err $tab $n '「混ぜ方」は違う相を2つ書いてください(例: fire; wood。基本の相なら空)'; continue }
    $unknown = @($mix | Where-Object { -not $aspects.Contains($_) })
    if ($unknown.Count -gt 0) { Add-Err $tab $n "「混ぜ方」の「$($unknown -join '、')」が、この行より上にありません"; continue }
    $pair = "$($mix[0])+$($mix[1])"
    if ($aspectMix.ContainsKey($pair)) { Add-Err $tab $n "「混ぜ方」が「$($aspectMix[$pair])」と同じです"; continue }
    foreach ($k in @($pair, "$($mix[1])+$($mix[0])")) { $aspectMix[$k] = $id; $aspectDecls.Add("data modify storage test: asset.aspect_mix.`"$k`" set value `"$id`"") }
    $mixText = ",mix:$(Snbt-Strs $mix)"
  }
  $aspects[$id] = @{ name = $name; color = $color }
  $aspectDecls.Add("scoreboard objectives add test.aspect.$id dummy")
  $aspectDecls.Add("data modify storage test: asset.aspects append value {id:`"$id`",label:`"$(Esc $name)`",color:`"$color`"$mixText}")
}

# 「fire=2; wind=1」 → snbt [{id, label, color, n}] と、表示用の「火2 風1」「火+2 風+1」
function Parse-Aspects($tab, $row, $col, [string]$text) {
  $list = @(); $plain = @(); $gain = @()
  Check-NoDupKeys $tab $row $col $text ';'
  $pairs = Parse-Pairs $tab $row $col $text ';'
  foreach ($a in $pairs.Keys) {
    if (-not $aspects.Contains($a)) { Add-Err $tab $row "「$col」の相「$a」が「相」タブにありません"; continue }
    if (-not (Check-Int $tab $row "$col の $a" $pairs[$a] 1)) { continue }
    $list += "{id:`"$a`",label:`"$(Esc $aspects[$a].name)`",color:`"$($aspects[$a].color)`",n:$($pairs[$a])}"
    $plain += "$($aspects[$a].name)$($pairs[$a])"; $gain += "$($aspects[$a].name)+$($pairs[$a])"
  }
  return @{ snbt = "[$($list -join ',')]"; plain = ($plain -join ' '); gain = ($gain -join ' ') }
}

# ---------------------------------------------------------------- 魔法の数値(要素ごとのコストと、要素の関数に渡す params)

# 「魔法の要素」タブ: 要素の一覧。置き場所が type なら asset.magic.types、effect / status なら asset.magic.effects に、表の順で並べる。
# 要素の関数は asset/magic/<置き場所>/<id>。「バフ」がある要素は関数を持たず、共通の asset/magic/buff を使う
$MagicForms = @('self', 'projectile', 'aoe', 'place', 'beam', 'field', 'self_sustain')
$MagicRoles = @{ type = @('delivery', 'modifier', 'link'); effect = @('attack', 'support', 'modifier'); status = @('attack', 'support', 'modifier') }
$magicReg = [ordered]@{}
$elementDecls = New-Object System.Collections.Generic.List[string]
$elementRefs = New-Object System.Collections.Generic.List[object]
foreach ($r in $data.magic_elements) {
  $tab = $Tabs.magic_elements; $n = $r.__row; $mid = Cell $r 'id'; $folder = Cell $r '置き場所'; $role = Cell $r '系統'; $color = Cell $r '色'
  if (-not (Check-Id $tab $n 'id' $mid)) { continue }
  if ($magicReg.Contains($mid)) { Add-Err $tab $n "id「$mid」が重複しています"; continue }
  if (-not $MagicRoles.ContainsKey($folder)) { Add-Err $tab $n "「置き場所」($folder) は type / effect / status のどれかにしてください"; continue }
  $label = Cell $r '名前'; $kind = Cell $r '種類'; $icon = Cell $r 'アイコン'; $item = Cell $r 'アイテム'; $buff = Cell $r 'バフ'
  if ($label -eq '' -or $item -eq '') { Add-Err $tab $n '「名前」と「アイテム」は必須です' }
  if (@('form', 'mod', 'link', 'effect') -cnotcontains $kind) { Add-Err $tab $n "「種類」($kind) は form / mod / link / effect のどれかにしてください" }
  if ($MagicRoles[$folder] -cnotcontains $role) { Add-Err $tab $n "「系統」($role) は、置き場所が $folder なら $($MagicRoles[$folder] -join ' / ') のどれかにしてください" }
  foreach ($c in @($color, (Cell $r '品名の色'))) { if ($c -ne '' -and $TextColors -cnotcontains $c) { Add-Err $tab $n "色「$c」はありません" } }
  if ($color -eq '') { Add-Err $tab $n '「色」は必須です' }
  if ($icon -notmatch '^[0-9A-Fa-f]{4}$') { Add-Err $tab $n "「アイコン」($icon) はリソースパックの文字の番号(例: E021)にしてください" }
  $cats = @(Split-Ids (Cell $r '組める系統')); $conf = @(Split-Ids (Cell $r '併用不可')); $after = @(Split-Ids (Cell $r '前の段')); $events = @(Split-Ids (Cell $r '弾の処理'))
  foreach ($c in $cats) { if ($MagicRoles.effect -cnotcontains $c) { Add-Err $tab $n "「組める系統」の「$c」は $($MagicRoles.effect -join ' / ') のどれかにしてください" } }
  foreach ($a in $after) { if ($MagicForms -cnotcontains $a) { Add-Err $tab $n "「前の段」の「$a」は $($MagicForms -join ' / ') のどれかにしてください" } }
  if (($role -eq 'link') -ne ($after.Count -gt 0)) { Add-Err $tab $n '「前の段」は、つなぎ(系統 link)にだけ必ず書きます' }
  $s = "id:`"$mid`",label:`"$(Esc $label)`",color:`"$color`",icon:`"\u$icon`",kind:`"$kind`",item:`"$item`""
  if ($folder -eq 'type') {
    $list = 'types'
    foreach ($k in @('最大', '必要な形', '競合グループ', 'ステータス', 'バフ')) { if ((Cell $r $k) -ne '') { Add-Err $tab $n "「$k」は効果(置き場所 effect / status)だけの列です" } }
    $s += ",role:`"$role`""
    if ($after.Count) { $s += ",after:$(Snbt-Strs $after)" }
    $s += ",conflicts:$(Snbt-Strs $conf),effect_categories:$(Snbt-Strs $cats)"
    foreach ($c in $conf) { $elementRefs.Add(@($n, '併用不可', $c)) }
    if ($events.Count) {
      foreach ($ev in $events) { if (-not (Test-Path (Join-Path $fnRoot "projectile\on\$ev\$mid.mcfunction"))) { Add-Err $tab $n "「弾の処理」の $ev には projectile/on/$ev/$mid.mcfunction が必要です" } }
      $s += ",projectile_events:{$(@($events | ForEach-Object { "$($_):1b" }) -join ',')}"
    }
  } else {
    $list = 'effects'
    foreach ($k in @('組める系統', '併用不可', '前の段', '弾の処理')) { if ((Cell $r $k) -ne '') { Add-Err $tab $n "「$k」はタイプ(置き場所 type)だけの列です" } }
    [void](Check-Int $tab $n '最大' (Cell $r '最大') 1)
    $s += ",max:$(Cell $r '最大'),category:`"$role`""
    $need = Cell $r '必要な形'; $group = Cell $r '競合グループ'; $stat = Cell $r 'ステータス'
    if ($need -ne '') { $elementRefs.Add(@($n, '必要な形', $need)); $s += ",requires_type:`"$need`"" }
    if ($group -ne '') { $s += ",conflict:`"$group`"" }
    if ($stat -ne '') { if ($BaseStats -cnotcontains $stat) { Add-Err $tab $n "「ステータス」($stat) がありません" }; $s += ",stat:`"$stat`"" }
    if ($buff -ne '') { if ($BuffIds -cnotcontains $buff) { Add-Err $tab $n "バフ「$buff」が init/asset/buff/buffs にありません" }; $s += ",buff:`"$buff`"" }
  }
  $turn = Cell $r 'ターン制'
  if ($turn -eq '不可') { $s += ',battle:0b' } elseif ($turn -ne '') { Add-Err $tab $n "「ターン制」($turn) は 不可 か空にしてください" }
  $iname = Cell $r '品名'
  if ($iname -ne '') { $ic = Cell $r '品名の色'; if ($ic -ne '') { $ic = "color:`"$ic`"," }; $s += ",name:{italic:0b,$($ic)text:`"$(Esc $iname)`"}" }
  $elementDecls.Add("data modify storage test: asset.magic.$list append value {$s,folder:`"$folder`"}")
  $rel = if ($buff -ne '') { 'asset\magic\buff.mcfunction' } else { "asset\magic\$folder\$mid.mcfunction" }
  $params = @()
  if (Test-Path (Join-Path $fnRoot $rel)) { $params = @(Macro-Args (Read-Fn $rel) | Where-Object { $_ -ne 'cost' -and $_ -ne 'buff' }) } else { Add-Err $tab $n "要素「$mid」の関数 $($rel -replace '\\', '/') がありません(バフを付けるだけなら「バフ」を書きます)" }
  $magicReg[$mid] = @{ list = $list; role = $(if ($folder -eq 'type') { $role } else { '' }); after = $after; label = $label; params = $params }
}
foreach ($x in $elementRefs) { if (-not $magicReg.Contains($x[2]) -or $magicReg[$x[2]].list -ne 'types') { Add-Err $Tabs.magic_elements $x[0] "「$($x[1])」のタイプ「$($x[2])」がありません" } }
# 時間に関わる要素の params の下限。0以下だと壊れるものは1以上、0でも意味が通るものは0以上。
#   period/interval: 0 だと進まない / duration: 0 だと出た瞬間に消える / count: 0 だと一度も起きない
#   max_alive: 0 だと1つも出せない / mp_per_second: 0 は「無料」として意味がある
#   radius: 0 だと誰も探せない / turn: 0 は「向きを変えない」として意味がある
$MagicParamMin = @{
  'continuous' = [ordered]@{ period = 1; duration = 1; mp_per_second = 0 }
  'homing'     = [ordered]@{ radius = 1; turn = 0; delay_ticks = 0 }
  'periodic'   = [ordered]@{ interval = 1; count = 1 }
}

# 回復・シールドの量(test:magic/effect/amount)の params。ref は詠唱者のステータス(test.status.<ref>)で、
# 説明文に名前を出すため「ステータス」タブに <ref>_add の行があるものだけ。percent は整数%、flat は表示の単位の整数、duration は秒
$AmountRefs = @($BaseStats | Where-Object { $StatLabel.ContainsKey("$($_)_add") })
$AmountSpec = [ordered]@{ percent = @(0, 200000); flat = @(0, 1000000); duration = @(1, 100000) }
function Check-AmountParam($tab, $row, $col, [string]$key, [string]$value) {
  if ($key -eq 'ref') {
    if ($AmountRefs -cnotcontains $value) { Add-Err $tab $row "「$col」の ref ($value) は $($AmountRefs -join ' / ') のどれかにしてください"; return $null }
    return "`"$value`""
  }
  $lim = $AmountSpec[$key]
  if ($value -notmatch '^\d+$' -or [long]$value -lt $lim[0] -or [long]$value -gt $lim[1]) { Add-Err $tab $row "「$col」の $key ($value) は $($lim[0])〜$($lim[1]) の整数にしてください"; return $null }
  return ([long]$value).ToString()
}

$magicDecls = New-Object System.Collections.Generic.List[string]
$magicSeen = @{}
$magicValueParams = @{}
foreach ($r in $data.magic_values) {
  $tab = $Tabs.magic_values; $n = $r.__row
  $id = Cell $r '要素'; $cost = Cell $r 'コスト'
  if (-not $magicReg.Contains($id)) { Add-Err $tab $n "要素「$id」が「魔法の要素」タブにありません"; continue }
  if ($magicSeen.ContainsKey($id)) { Add-Err $tab $n "要素「$id」が重複しています"; continue }
  $magicSeen[$id] = $true
  [void](Check-Int $tab $n 'コスト' $cost 0)
  $params = Parse-Pairs $tab $n 'params' (Cell $r 'params') ';'
  foreach ($need in $magicReg[$id].params) { if (-not $params.Contains($need)) { Add-Err $tab $n "要素「$id」には params の $need が必要です" } }
  # 時間に関わる数値は、0以下だと「進まない」「何も起きない」「止まらない」といった壊れ方をするので
  # 書き出す前に範囲を確かめる(キー => 許す最小値)
  if ($MagicParamMin.ContainsKey($id)) {
    foreach ($k in $MagicParamMin[$id].Keys) {
      if ($params.Contains($k)) { [void](Check-Int $tab $n "要素「$id」の params の $k" $params[$k] $MagicParamMin[$id][$k]) }
    }
  }
  if ($params.Contains('ref')) {
    foreach ($k in @('ref') + @($AmountSpec.Keys)) { if ($params.Contains($k)) { [void](Check-AmountParam $tab $n "要素「$id」の params" $k $params[$k]) } }
  }
  # ダッシュの距離: 小数(例: 3.25)を許すため Check-Int は使わず、有限の正の数かを直接確かめる
  if ($id -eq 'dash') {
    $dDist = $params['distance']
    $dOk = $false; $dParsed = [decimal]0
    if ($null -ne $dDist -and $dDist -match $NumPattern) { $dOk = [decimal]::TryParse($dDist, [Globalization.NumberStyles]::Float, [Globalization.CultureInfo]::InvariantCulture, [ref]$dParsed) }
    if (-not $dOk -or $dParsed -le 0) { Add-Err $tab $n "要素「dash」の params の distance ($dDist) は0より大きい数値にしてください" }
  }
  $ps = @($params.Keys | ForEach-Object { "$($_):$(Snbt-Value $params[$_])" }) -join ','
  $magicDecls.Add("data modify storage test: asset.magic.$($magicReg[$id].list)[{id:`"$id`"}] merge value {cost:$cost,params:{$ps}$(Desc-Field (Cell $r '説明'))}")
  # 魔法台で作るときに使う相(test:magic/table/cost)
  $k = Parse-Aspects $tab $n '相' (Cell $r '相')
  $magicDecls.Add("data modify storage test: asset.magic.aspect.$id set value {need:$($k.snbt),text:`"$(Esc $k.plain)`"}")
  $magicValueParams[$id] = $params
}
foreach ($id in $magicReg.Keys) { if (-not $magicSeen.ContainsKey($id)) { Add-Err $Tabs.magic_values 0 "要素「$id」の行がありません(すべての要素に コスト と params が要ります)" } }

# ---------------------------------------------------------------- 組み合わせ(どの要素の組が何になるか)
#
# 「どの組み合わせが成立し、何になるか」はこの表が持つ。クラフトの検証・魔法台の説明・実行時の
# ディスパッチはすべて同じ表(asset.magic.combos → test:magic/combo/match)を読む。
#   適用     段 = 1つの段の中の組み合わせ / つなぎ = 段と段のつなぎ方
#   必須要素 すべて入っていること。ほかの要素が増えても行は無効にならない(部分一致)
#   禁止要素 1つでも入っていたらこの行は当たらない
#   発生元   any = どこからでも / player = プレイヤーが直接唱えた段 / source = 設置物や弾が起こした段
#   挙動     magic/combo/behavior/<挙動>.mcfunction。データからはここに並ぶ名前しか選べない
#   params   挙動の関数の $(…) をすべて埋めること
$ComboApply = [ordered]@{ '段' = 'stage'; 'つなぎ' = 'link' }
$ComboEmitters = @('any', 'player', 'source')
# 支払い: 前払い = 唱えたときに消費MPを払う(今までの魔法すべて) /
#         維持   = 唱えたときは払わず、続けているあいだ払う(押し続けるビーム)。
#         維持の段は、その段の要素のコストを見積り(アイテムの消費MP)に入れない
$ComboPay = [ordered]@{ '前払い' = 'upfront'; '維持' = 'upkeep' }
$ComboBehaviors = @{}
foreach ($f in Get-ChildItem (Join-Path $fnRoot 'magic\combo\behavior') -Filter *.mcfunction) { $ComboBehaviors[$f.BaseName] = Macro-Args ([IO.File]::ReadAllText($f.FullName, [Text.Encoding]::UTF8)) }

# 要素の一覧(「; 」区切り)を読む。未知の要素は誤り
function Parse-Elements($tab, $row, $col, [string]$text) {
  $out = New-Object System.Collections.Generic.List[string]
  foreach ($part in ($text -split ';')) {
    $p = $part.Trim(); if ($p -eq '') { continue }
    if (-not $magicReg.Contains($p)) { Add-Err $tab $row "「$col」の要素「$p」が「魔法の要素」タブにありません"; continue }
    if ($out.Contains($p)) { Add-Err $tab $row "「$col」の要素「$p」が重複しています"; continue }
    $out.Add($p)
  }
  return $out
}

$combos = [ordered]@{}
foreach ($r in $data.combos) {
  $tab = $Tabs.combos; $n = $r.__row
  $id = Cell $r 'id'
  if (-not (Check-Id $tab $n 'id' $id)) { continue }
  if ($combos.Contains($id)) { Add-Err $tab $n "id「$id」が重複しています"; continue }
  $applyJa = Cell $r '適用'; $emitter = Cell $r '発生元'; $behavior = Cell $r '挙動'; $desc = Cell $r '説明'
  # 支払いは空なら「前払い」(今までの魔法と同じ)
  $payJa = Cell $r '支払い'; if ($payJa -eq '') { $payJa = '前払い' }
  if (-not $ComboPay.Contains($payJa)) { Add-Err $tab $n "「支払い」($payJa) は $(@($ComboPay.Keys) -join ' / ') のどちらかにしてください"; continue }
  if (-not $ComboApply.Contains($applyJa)) { Add-Err $tab $n "「適用」($applyJa) は $(@($ComboApply.Keys) -join ' / ') のどちらかにしてください"; continue }
  if ($ComboEmitters -notcontains $emitter) { Add-Err $tab $n "「発生元」($emitter) は $($ComboEmitters -join ' / ') のどれかにしてください"; continue }
  if (-not $ComboBehaviors.ContainsKey($behavior)) { Add-Err $tab $n "「挙動」($behavior) の関数 magic/combo/behavior/$behavior.mcfunction がありません(今あるもの: $(@($ComboBehaviors.Keys | Sort-Object) -join ' / '))"; continue }
  if ($desc -eq '') { Add-Err $tab $n '「説明」が空です(魔法台のプレビューと、成立しないときの理由に出します)' }
  $req = Parse-Elements $tab $n '必須要素' (Cell $r '必須要素')
  $forb = Parse-Elements $tab $n '禁止要素' (Cell $r '禁止要素')
  if ($req.Count -eq 0) { Add-Err $tab $n '「必須要素」が空です(何も書かないと全ての組み合わせに当たってしまいます)'; continue }
  foreach ($e in $req) { if ($forb.Contains($e)) { Add-Err $tab $n "要素「$e」が「必須要素」と「禁止要素」の両方にあります(この行は決して当たりません)" } }
  # params: 挙動の関数の $(…) をすべて埋める。値はそのまま(内部の値)
  $params = Parse-Pairs $tab $n 'params' (Cell $r 'params') ';'
  foreach ($need in $ComboBehaviors[$behavior]) { if (-not $params.Contains($need)) { Add-Err $tab $n "「挙動」$behavior には params の $need が必要です" } }
  $apply = $ComboApply[$applyJa]
  # つなぎの行は、つなぎの要素1つと、その前に来る形態を並べる。手書きの一覧の after と食い違っていたら当たらない
  if ($apply -eq 'link') {
    $links = @($req | Where-Object { $magicReg[$_].role -eq 'link' })
    if ($links.Count -ne 1) { Add-Err $tab $n "「適用」が つなぎ の行は、「必須要素」につなぎ(role:`"link`")の要素をちょうど1つ入れてください(今: $($links.Count) 個)"; continue }
    # 継続と組んだ形は、投射→beam・範囲→field・自己→self_sustain として見る(magic/crafter/stage/link と同じ)
    $rest = @($req | Where-Object { $_ -ne $links[0] })
    if ($rest -contains 'continuous') {
      $contForm = @{ projectile = 'beam'; aoe = 'field'; self = 'self_sustain' }
      $rest = @($rest | Where-Object { $_ -ne 'continuous' } | ForEach-Object { if ($contForm.ContainsKey($_)) { $contForm[$_] } else { $_ } })
    }
    foreach ($h in $rest) {
      if ($magicReg[$links[0]].after -notcontains $h) { Add-Warn $tab $n "つなぎ「$($links[0])」の「前の段」に「$h」がありません(「魔法の要素」タブ。このままではこの行は当たりません)" }
    }
  } else {
    foreach ($e in $req) { if ($magicReg[$e].role -eq 'link') { Add-Err $tab $n "「適用」が 段 の行に、つなぎの要素「$e」は入れられません" } }
  }
  $ps = @($params.Keys | ForEach-Object { "$($_):$(Snbt-Value $params[$_])" }) -join ','
  # 「支払い」が 維持 なのは段の行だけ(つなぎは段ではないので払い方を持たない)
  if ($apply -ne 'stage' -and $ComboPay[$payJa] -eq 'upkeep') { Add-Err $tab $n '「支払い」が 維持 にできるのは「適用」が 段 の行だけです' }
  $combos[$id] = @{ row = $n; apply = $apply; req = $req; forb = $forb; emitter = $emitter; behavior = $behavior; pay = $ComboPay[$payJa]; params = $ps; desc = $desc }
}

# 相反する行を弾く。「同時に成立しうる2行が、同じ出力(挙動とparams)にならない」ものは誤り。
# 同時に成立しうる = 適用が同じ・発生元が重なる・一方の必須要素が他方の禁止要素に入っていない
$comboIds = @($combos.Keys)
for ($i = 0; $i -lt $comboIds.Count; $i++) {
  for ($j = $i + 1; $j -lt $comboIds.Count; $j++) {
    $a = $combos[$comboIds[$i]]; $b = $combos[$comboIds[$j]]
    if ($a.apply -ne $b.apply) { continue }
    if ($a.emitter -ne $b.emitter -and $a.emitter -ne 'any' -and $b.emitter -ne 'any') { continue }
    $both = @($a.req) + @($b.req)
    $banned = @($a.forb) + @($b.forb)
    $blocked = $false
    foreach ($e in $both) { if ($banned -contains $e) { $blocked = $true; break } }
    if ($blocked) { continue }
    if ($a.behavior -eq $b.behavior -and $a.params -eq $b.params -and $a.pay -eq $b.pay) {
      Add-Warn $Tabs.combos $b.row "行「$($comboIds[$j])」は行「$($comboIds[$i])」と同時に成立しますが、結果が同じなので害はありません"
      continue
    }
    Add-Err $Tabs.combos $b.row "行「$($comboIds[$j])」と行「$($comboIds[$i])」($($a.row) 行目)は同時に成立しうるのに、挙動が違います($($b.behavior) / $($a.behavior))。どちらかの「禁止要素」で切り分けてください"
  }
}

$comboDecls = New-Object System.Collections.Generic.List[string]
foreach ($id in $combos.Keys) {
  $c = $combos[$id]
  $rq = @($c.req | ForEach-Object { "`"$_`"" }) -join ','
  $fb = @($c.forb | ForEach-Object { "`"$_`"" }) -join ','
  $comboDecls.Add("data modify storage test: asset.magic.combos append value {id:`"$id`",apply:`"$($c.apply)`",require:[$rq],forbid:[$fb],emitter:`"$($c.emitter)`",behavior:`"$($c.behavior)`",pay:`"$($c.pay)`",params:{$($c.params)},desc:`"$(Esc $c.desc)`"}")
}
if ($combos.Count -eq 0) { Add-Err $Tabs.combos 0 '行が1つもありません(どの魔法も組み立てられなくなります)' }

# ---------------------------------------------------------------- 魔法構成(信頼済みの組み立て列。武器の核などが使う既定レシピ)
#
# 「魔法構成」タブは、魔法台を介さずコード側(武器の核など)が使う組み立て列(magic_recipe)を表で持つ。
#   1行 = 1段(「段」が1〜Nの整数で、行はidごとに連続していること)。同じidの行は何行あってもよく、
#   シート上では他のidの行と混ざっていてもよい(id→段の順に並べ直して処理する)
#   要素: その段に積む要素(重ねがけは同じidを「;」で繰り返す。重複は許す)
#   params: その段の要素に status の数値を上書きするための固定値(下のALLOWLIST参照)。要素の関数自体の
#           paramsではない(そちらは「魔法の数値」タブが持つ)
#   次のつなぎ: 最後の段(最大の段)以外は必須、最後の段は空。つなぎの要素(role:"link")のid
#   つなぎparams/つなぎMPコスト: 次のつなぎのパラメータ上書き(省略した分は「魔法の数値」タブの値を使う)とコスト上書き
$ActionParamSpec = [ordered]@{
  'aoe.radius'              = @{ kind = 'int'; min = 1;  max = $null; require = @('aoe') }
  'aoe.half_angle'          = @{ kind = 'int'; min = 0;  max = 180;   require = @('aoe') }
  'aoe.shape'               = @{ kind = 'enum'; values = @('cone', 'circle'); require = @('aoe') }
  'projectile.speed'        = @{ kind = 'int'; min = 1;  max = $null; require = @('projectile') }
  'projectile.range'        = @{ kind = 'int'; min = 1;  max = $null; require = @('projectile') }
  'projectile.gravity'      = @{ kind = 'int'; min = 0;  max = $null; require = @('projectile', 'gravity') }
  'place.life'              = @{ kind = 'num'; min = 0;  exclusive = $true;  require = @('place') }
  'continuous.period'       = @{ kind = 'int'; min = 1;  max = $null; require = @('continuous') }
  'continuous.duration'     = @{ kind = 'num'; min = 0;  exclusive = $true;  require = @('continuous') }
  'continuous.mp_per_second'= @{ kind = 'int'; min = 0;  max = $null; require = @('continuous') }
  'homing.radius'           = @{ kind = 'num'; min = 0;  exclusive = $true;  require = @('homing') }
  'homing.turn'             = @{ kind = 'int'; min = 0;  max = $null; require = @('homing') }
  'homing.delay_ticks'      = @{ kind = 'int'; min = 0;  max = $null; require = @('homing') }
  'data.magic.fire.base'    = @{ kind = 'int'; min = 0;  max = $null; require = @('fire') }
  'data.magic.water.base'   = @{ kind = 'int'; min = 0;  max = $null; require = @('water') }
  'data.magic.wood.base'    = @{ kind = 'int'; min = 0;  max = $null; require = @('wood') }
  'data.magic.metal.base'   = @{ kind = 'int'; min = 0;  max = $null; require = @('metal') }
  'data.magic.earth.base'   = @{ kind = 'int'; min = 0;  max = $null; require = @('earth') }
  'data.magic.atk'          = @{ kind = 'int'; min = 0;  max = $null; require = @('atk') }
  'heal.ref'                = @{ kind = 'amount'; require = @('heal') }
  'heal.percent'            = @{ kind = 'amount'; require = @('heal') }
  'heal.flat'               = @{ kind = 'amount'; require = @('heal') }
  'shield.ref'              = @{ kind = 'amount'; require = @('shield') }
  'shield.percent'          = @{ kind = 'amount'; require = @('shield') }
  'shield.flat'             = @{ kind = 'amount'; require = @('shield') }
  'shield.duration'         = @{ kind = 'amount'; require = @('shield') }
}

# 「;」区切りの要素一覧を読む。段の要素は重ねがけ(同じidの重複)を許し、つなぎ(role:"link")は書けない
function Parse-StageElements($tab, $row, $col, [string]$text) {
  $out = New-Object System.Collections.Generic.List[string]
  foreach ($part in ($text -split ';')) {
    $p = $part.Trim(); if ($p -eq '') { continue }
    if (@($magicReg.Keys) -cnotcontains $p) { Add-Err $tab $row "「$col」の要素「$p」が「魔法の要素」タブにありません"; continue }
    if ($magicReg[$p].role -eq 'link') { Add-Err $tab $row "「$col」の要素「$p」はつなぎの要素なので段には書けません"; continue }
    $out.Add($p)
  }
  return $out
}
function ActionCheck-Int($tab, $row, $col, [string]$value, [long]$min, $max) {
  if ($value -notmatch '^-?\d+$') { Add-Err $tab $row "「$col」($value) は整数にしてください"; return $null }
  $v = [long]$value
  # SNBT のバニラコマンドの素の整数(スコアボードも含む)は32bit int なので、ここで上限を課す(エンジン表現の都合。ゲーム上の上限ではない)
  $effMax = if ($null -ne $max) { [long]$max } else { [long][int]::MaxValue }
  if ($v -lt $min) { Add-Err $tab $row "「$col」($value) は$min 以上にしてください"; return $null }
  if ($v -gt $effMax) { Add-Err $tab $row "「$col」($value) は$effMax 以下にしてください"; return $null }
  return $v.ToString()
}
function ActionCheck-Num($tab, $row, $col, [string]$value, [decimal]$min, [bool]$exclusive) {
  if ($value -notmatch $NumPattern) { Add-Err $tab $row "「$col」($value) が数値ではありません"; return $null }
  $d = [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture)
  if ($exclusive) { if ($d -le $min) { Add-Err $tab $row "「$col」($value) は$min より大きくしてください"; return $null } }
  elseif ($d -lt $min) { Add-Err $tab $row "「$col」($value) は$min 以上にしてください"; return $null }
  return $d.ToString([Globalization.CultureInfo]::InvariantCulture)
}

$actionGroups = [ordered]@{}
foreach ($r in $data.action_recipes) {
  $tab = $Tabs.action_recipes; $n = $r.__row
  $id = Cell $r 'id'
  if (-not (Check-Id $tab $n 'id' $id)) { continue }
  if (-not $actionGroups.Contains($id)) { $actionGroups[$id] = New-Object System.Collections.Generic.List[object] }
  $actionGroups[$id].Add($r)
}

$actionRecipes = [ordered]@{}
foreach ($id in $actionGroups.Keys) {
  # PS5.1: List[object] を @() で直接くるむと引数型が合わないことがあるので ToArray() を使う
  $rows = $actionGroups[$id].ToArray()
  $tab = $Tabs.action_recipes
  # 段で昇順に並べ、重複・抜けを検める
  $withStage = New-Object System.Collections.Generic.List[object]
  $stageSeen = @{}
  $stageOk = $true
  foreach ($r in $rows) {
    $n = $r.__row
    $stageStr = ActionCheck-Int $tab $n '段' (Cell $r '段') 1 $null
    if ($null -eq $stageStr) { $stageOk = $false; continue }
    $st = [int]$stageStr
    if ($stageSeen.ContainsKey($st)) { Add-Err $tab $n "id「$id」の段 $st が重複しています"; $stageOk = $false; continue }
    $stageSeen[$st] = $true
    $withStage.Add(@{ row = $r; stage = $st })
  }
  if (-not $stageOk) { continue }
  $sorted = @($withStage | Sort-Object { $_.stage })
  for ($i = 0; $i -lt $sorted.Count; $i++) {
    if ($sorted[$i].stage -ne ($i + 1)) { Add-Err $tab $sorted[$i].row.__row "id「$id」の段は1から連続した整数にしてください(抜けか重複があります)"; $stageOk = $false }
  }
  if (-not $stageOk) { continue }

  $buildIds = New-Object System.Collections.Generic.List[string]
  $settings = New-Object System.Collections.Generic.List[object]
  $ok = $true
  for ($i = 0; $i -lt $sorted.Count; $i++) {
    $r = $sorted[$i].row; $n = $r.__row; $isFinal = ($i -eq $sorted.Count - 1)

    # PowerShellのパイプ出力は要素数1だとスカラーに潰れるので、@()で必ず配列にしてから使う
    $elems = @(Parse-StageElements $tab $n '要素' (Cell $r '要素'))
    if ($elems.Count -eq 0) { Add-Err $tab $n '「要素」が空です'; $ok = $false; continue }
    foreach ($e in $elems) { $buildIds.Add($e) }

    Check-NoDupKeys $tab $n 'params' (Cell $r 'params') ';'
    $params = Parse-Pairs $tab $n 'params' (Cell $r 'params') ';'
    $stageSettings = [ordered]@{}
    foreach ($k in $params.Keys) {
      if (@($ActionParamSpec.Keys) -cnotcontains $k) { Add-Err $tab $n "「params」のキー「$k」は使えません(使えるのは $(@($ActionParamSpec.Keys) -join ' / '))"; continue }
      $spec = $ActionParamSpec[$k]
      foreach ($need in $spec.require) { if ($elems -cnotcontains $need) { Add-Err $tab $n "「params」の$k には、この段の「要素」に $need が要ります" } }
      $v = $params[$k]
      if ($spec.kind -eq 'int') {
        $norm = ActionCheck-Int $tab $n "params の $k" $v $spec.min $spec.max
        if ($null -ne $norm) { $stageSettings[$k] = $norm }
      } elseif ($spec.kind -eq 'num') {
        $norm = ActionCheck-Num $tab $n "params の $k" $v $spec.min $spec.exclusive
        if ($null -ne $norm) { $stageSettings[$k] = $norm }
      } elseif ($spec.kind -eq 'amount') {
        $norm = Check-AmountParam $tab $n 'params' ($k -split '\.')[1] $v
        if ($null -ne $norm) { $stageSettings[$k] = $norm }
      } else {
        if ($spec.values -cnotcontains $v) { Add-Err $tab $n "「params」の$k ($v) は $($spec.values -join ' / ') のどれかにしてください" }
        else { $stageSettings[$k] = "`"$v`"" }
      }
    }

    $mp = Cell $r 'MPコスト'
    $stageCost = $null
    if ($mp -ne '') { $stageCost = ActionCheck-Int $tab $n 'MPコスト' $mp 0 $null }

    $linkJa = Cell $r '次のつなぎ'; $linkParamsText = Cell $r 'つなぎparams'; $linkCostText = Cell $r 'つなぎMPコスト'
    $link = $null
    if ($isFinal) {
      if ($linkJa -ne '') { Add-Err $tab $n '「次のつなぎ」は最後の段には書けません' }
      if ($linkParamsText -ne '') { Add-Err $tab $n '「つなぎparams」は「次のつなぎ」が無い行には書けません' }
      if ($linkCostText -ne '') { Add-Err $tab $n '「つなぎMPコスト」は「次のつなぎ」が無い行には書けません' }
    } else {
      if ($linkJa -eq '') { Add-Err $tab $n '「次のつなぎ」が空です(最後の段以外は必須です)'; $ok = $false; continue }
      if ((@($magicReg.Keys) -cnotcontains $linkJa) -or $magicReg[$linkJa].role -ne 'link') { Add-Err $tab $n "「次のつなぎ」($linkJa) が魔法の一覧でつなぎ(role:`"link`")としてありません"; $ok = $false; continue }
      $buildIds.Add($linkJa)
      Check-NoDupKeys $tab $n 'つなぎparams' $linkParamsText ';'
      $linkOverrides = Parse-Pairs $tab $n 'つなぎparams' $linkParamsText ';'
      $linkOk = [ordered]@{}
      foreach ($k in $linkOverrides.Keys) {
        if ($magicReg[$linkJa].params -cnotcontains $k) { Add-Err $tab $n "「つなぎparams」のキー「$k」はつなぎ「$linkJa」の params にありません(使えるのは $(@($magicReg[$linkJa].params) -join ' / '))"; continue }
        $v = $linkOverrides[$k]
        if ($k -eq 'count') {
          # count は正の整数(32bit int の範囲)。先頭の0や桁あふれを残さないよう、検証済みの値で持ち直す
          $normCount = ActionCheck-Int $tab $n 'つなぎparams の count' $v 1 $null
          if ($null -ne $normCount) { $linkOk[$k] = $normCount }
          continue
        }
        if ($v -notmatch $NumPattern) { Add-Err $tab $n "「つなぎparams」の$k ($v) が数値ではありません"; continue }
        $d = [decimal]::Parse($v, [Globalization.CultureInfo]::InvariantCulture)
        if ($d -le 0) { Add-Err $tab $n "「つなぎparams」の$k ($v) は0より大きい数値にしてください"; continue }
        $linkOk[$k] = $d.ToString([Globalization.CultureInfo]::InvariantCulture)
      }
      $linkParamsFinal = [ordered]@{}
      foreach ($k in $magicReg[$linkJa].params) {
        if ($linkOk.Contains($k)) { $linkParamsFinal[$k] = $linkOk[$k] }
        elseif ($magicValueParams.ContainsKey($linkJa) -and $magicValueParams[$linkJa].Contains($k)) { $linkParamsFinal[$k] = $magicValueParams[$linkJa][$k] }
        else { Add-Err $tab $n "つなぎ「$linkJa」の params の $k に既定値がありません(「魔法の数値」タブを確かめてください)" }
      }
      $linkCost = $null
      if ($linkCostText -ne '') { $linkCost = ActionCheck-Int $tab $n 'つなぎMPコスト' $linkCostText 0 $null }
      $link = @{ params = $linkParamsFinal; cost = $linkCost }
    }

    $settings.Add(@{ stage = $stageSettings; cost = $stageCost; link = $link })
  }
  if (-not $ok) { continue }
  $actionRecipes[$id] = @{ build = $buildIds; settings = $settings }
}
if ($data.action_recipes.Count -gt 0 -and $actionRecipes.Count -eq 0 -and $Errors.Count -eq 0) { Add-Err $Tabs.action_recipes 0 '有効な行がありません' }

# 職業スキルの種類「magic」が参照するレシピidを、「魔法構成」タブを読み終えた今になって確かめる(action_recipesは職業スキルより後に読むため)
foreach ($pend in $pendingMagicRefs) {
  if (@($actionRecipes.Keys) -cnotcontains $pend.recipeId) {
    Add-Err $pend.tab $pend.row "職業「$($pend.jobId)」のスキル「$($pend.skillId)」の params の recipe「$($pend.recipeId)」が「魔法構成」タブにありません"
  }
}

$actionDecls = New-Object System.Collections.Generic.List[string]
$actionDecls.Add('data modify storage test: asset.action.recipes set value {}')
foreach ($id in $actionRecipes.Keys) {
  $rec = $actionRecipes[$id]
  $build = @($rec.build | ForEach-Object { "`"$_`"" }) -join ','
  $actionDecls.Add("data modify storage test: asset.action.recipes.$id set value {build:[$build],settings:[]}")
  foreach ($s in $rec.settings) {
    $actionDecls.Add("data modify storage test: asset.action.recipes.$id.settings append value {stage:{}}")
    foreach ($k in $s.stage.Keys) {
      $actionDecls.Add("data modify storage test: asset.action.recipes.$id.settings[-1].stage.$k set value $($s.stage[$k])")
    }
    if ($null -ne $s.cost) { $actionDecls.Add("data modify storage test: asset.action.recipes.$id.settings[-1].cost set value $($s.cost)") }
    if ($null -ne $s.link) {
      $actionDecls.Add("data modify storage test: asset.action.recipes.$id.settings[-1].link set value {}")
      foreach ($k in $s.link.params.Keys) {
        $actionDecls.Add("data modify storage test: asset.action.recipes.$id.settings[-1].link.params.$k set value $($s.link.params[$k])")
      }
      if ($null -ne $s.link.cost) { $actionDecls.Add("data modify storage test: asset.action.recipes.$id.settings[-1].link.cost set value $($s.link.cost)") }
    }
  }
}

# ---------------------------------------------------------------- 職業スキルのツリー表示(見るだけのアドバンスメント)
#
# 既存の「職業」「職業スキル」タブ(canonical)から、見るだけのアドバンスメントを data/test/advancement/job_tree/ に生成する。
# 付与・剥奪・SP/MPの操作はこの単位では行わない(学習・リセットはJobステーションのまま、同期は次の単位で繋ぐ)。
#   <job>/root.json         職業の解放フラグをそのまま映す
#   <job>/skills/<node>.json 各スキルの習得フラグをそのまま映す
#   <job>/visibility/<node>.json 視覚上の葉(1つも他のスキルから視覚上の親に選ばれていないスキル)ごとに1つ。
#                               表示を持たない「取得済みの不可視の子」で、未習得の先祖を見せたまま実際の習得は変えない。
#                               スキルが1つも無い職業は、root 直下に1つだけ置く(タブ自体を見せ続けるため)
$AdvRoot = 'data/test/advancement/job_tree'
$AdvSkillIcon = [ordered]@{ stat_bonus = 'minecraft:golden_apple'; magic = 'minecraft:enchanted_book'; self_buff = 'minecraft:potion'; damage_cone = 'minecraft:fire_charge'; revive = 'minecraft:totem_of_undying' }
$AdvFallbackIcon = 'minecraft:nether_star'
function Adv-Icon([string]$kind) { if ($AdvSkillIcon.Contains($kind)) { return $AdvSkillIcon[$kind] } else { return $AdvFallbackIcon } }

# 職業1件の前提スキルの有向グラフ全体(視覚上の親だけでなく全ての前提スキル)に循環が無いか調べる。自己参照も循環として検める
function Find-SkillCycle($skills) {
  $state = @{}
  function Visit-SkillNode([string]$sid) {
    if ($state[$sid] -eq 2) { return $null }
    if ($state[$sid] -eq 1) { return @($sid) }
    $state[$sid] = 1
    foreach ($q in $skills[$sid].reqs) {
      if (-not $skills.Contains($q)) { continue }
      $found = Visit-SkillNode $q
      if ($null -ne $found) { return (@($sid) + $found) }
    }
    $state[$sid] = 2
    return $null
  }
  foreach ($sid in $skills.Keys) {
    if ($state[$sid] -ne 2) {
      $found = Visit-SkillNode $sid
      if ($null -ne $found) { return $found }
    }
  }
  return $null
}

$advFiles = [ordered]@{}   # data/test/advancement/job_tree 配下の相対パス(/区切り) => JSONテキスト
# アドバンスメントの付与・剥奪(test:job/advancement/sync、下の $genFns に足す)に使う OhMyDat のストレージ経路。job/unlock・job/skill/unlock と同じ8段
$OmdPath = 'oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4]'
$advSyncLines = New-Object System.Collections.Generic.List[string]
foreach ($jid in $jobs.Keys) {
  $job = $jobs[$jid]
  $cyc = Find-SkillCycle $job.skills
  if ($null -ne $cyc) { Add-Err $Tabs.job_skills 0 "職業「$jid」のスキルの前提が循環しています($($cyc -join ' → '))"; continue }

  $rootAdvId = "test:job_tree/$jid/root"
  $advFiles["$AdvRoot/$jid/root.json"] = @"
{
  "display": {
    "icon": {"id": "$AdvFallbackIcon"},
    "title": {"text": $(Json-Str $job.label), "color": "$($job.color)"},
    "description": {"text": ""},
    "background": "minecraft:gui/advancements/backgrounds/stone",
    "show_toast": false,
    "announce_to_chat": false,
    "hidden": false
  },
  "criteria": {
    "unlocked": {"trigger": "minecraft:impossible"}
  }
}
"@

  # 視覚上の親: 最初の前提スキル(無ければ職業のroot)。葉は、どのスキルからも視覚上の親として選ばれていないスキル
  $visualParent = @{}
  $isVisualParentOf = @{}
  foreach ($sid in $job.skills.Keys) {
    $reqs = $job.skills[$sid].reqs
    if ($reqs.Count -gt 0) { $visualParent[$sid] = $reqs[0]; $isVisualParentOf[$reqs[0]] = $true }
    else { $visualParent[$sid] = $null }
  }
  $leaves = @($job.skills.Keys | Where-Object { -not $isVisualParentOf.ContainsKey($_) })

  foreach ($sid in $job.skills.Keys) {
    $s = $job.skills[$sid]
    $parentAdvId = if ($null -eq $visualParent[$sid]) { $rootAdvId } else { "test:job_tree/$jid/skills/$($visualParent[$sid])" }
    $reqLabels = @($s.reqs | ForEach-Object { $job.skills[$_].label })
    $descParts = New-Object System.Collections.Generic.List[string]
    $descParts.Add("必要レベル $($s.lv)")
    $descParts.Add("消費SP $($s.cost)")
    if ($reqLabels.Count -gt 0) { $descParts.Add("前提: $($reqLabels -join '、')") }
    if ($s.kind -eq 'stat_bonus') {
      $effectTerms = @($s.statBonus.Keys | ForEach-Object {
        $k = $_; $d = $StatLabel["$($k)_add"]; if ($null -eq $d) { $d = @{ label = $k; unit = '' } }
        "$($d.label)+$($s.statBonus[$k])$($d.unit)"
      })
      $descParts.Add($effectTerms -join '、')
    } elseif ($s.kind -eq 'magic') {
      $elems = if ($actionRecipes.Contains($s.recipeId)) { $actionRecipes[$s.recipeId].build } else { @() }
      $elemLabels = @($elems | ForEach-Object { if ($magicReg.Contains($_)) { $magicReg[$_].label } else { $_ } })
      $descParts.Add("魔法: $($elemLabels -join '→')")
    } elseif ($s.kind -eq 'damage_cone') {
      $p = $s.params
      $descParts.Add("扇状攻撃: 威力$($p['multiplier'])%、角度$($p['angle'])°、射程$($p['reach'])、MP消費$(Mp-Text $p['mp_cost'])")
    } elseif ($s.kind -eq 'self_buff') {
      $p = $s.params
      $buffId = $p['buff_id']
      $advBuffText = if ($AdvBuffLabels.ContainsKey($buffId)) { $AdvBuffLabels[$buffId] } else { $buffId }
      $descParts.Add("自分に『$advBuffText』を$($p['stacks'])重ね付与")
    } elseif ($s.kind -eq 'revive') {
      $p = $s.params
      $descParts.Add("味方を復活: HP$($p['percent'])%、範囲$($p['radius'])、MP消費$(Mp-Text $p['mp_cost'])")
    } else {
      $effectTerms = @($s.params.Keys | ForEach-Object { "$($_)=$($s.params[$_])" })
      $descParts.Add("$($s.kind): $($effectTerms -join '、')")
    }
    $desc = $descParts -join ' / '
    $advFiles["$AdvRoot/$jid/skills/$sid.json"] = @"
{
  "parent": "$parentAdvId",
  "display": {
    "icon": {"id": "$(Adv-Icon $s.kind)"},
    "title": {"text": $(Json-Str $s.label)},
    "description": {"text": $(Json-Str $desc)},
    "show_toast": false,
    "announce_to_chat": false,
    "hidden": false
  },
  "criteria": {
    "learned": {"trigger": "minecraft:impossible"}
  }
}
"@
  }

  if ($job.skills.Count -eq 0) {
    $advFiles["$AdvRoot/$jid/visibility/root.json"] = @"
{
  "parent": "$rootAdvId",
  "criteria": {
    "visible": {"trigger": "minecraft:impossible"}
  }
}
"@
  } else {
    foreach ($leafId in $leaves) {
      $leafAdvId = "test:job_tree/$jid/skills/$leafId"
      $advFiles["$AdvRoot/$jid/visibility/$leafId.json"] = @"
{
  "parent": "$leafAdvId",
  "criteria": {
    "visible": {"trigger": "minecraft:impossible"}
  }
}
"@
    }
  }

  # 同期(test:job/advancement/sync)。canonical: 職業の解放は unlocked.<職業>、スキルの習得は data.<職業>.skills.<id>:1b。
  # 無ければ未解放・未習得として剥奪する。表示専用の visibility の印は常に付与する(習得フラグは変えない)
  $advSyncLines.Add("# 職業「$jid」")
  $advSyncLines.Add("execute if data storage $OmdPath.test.job.unlocked.$jid run advancement grant @s only $rootAdvId")
  $advSyncLines.Add("execute unless data storage $OmdPath.test.job.unlocked.$jid run advancement revoke @s only $rootAdvId")
  foreach ($sid in $job.skills.Keys) {
    $skillAdvId = "test:job_tree/$jid/skills/$sid"
    $advSyncLines.Add("execute if data storage $OmdPath.test.job.data.$jid.skills{$sid`:1b} run advancement grant @s only $skillAdvId")
    $advSyncLines.Add("execute unless data storage $OmdPath.test.job.data.$jid.skills{$sid`:1b} run advancement revoke @s only $skillAdvId")
  }
  if ($job.skills.Count -eq 0) {
    $advSyncLines.Add("advancement grant @s only test:job_tree/$jid/visibility/root")
  } else {
    foreach ($leafId in $leaves) {
      $advSyncLines.Add("advancement grant @s only test:job_tree/$jid/visibility/$leafId")
    }
  }
}

# アドバンスメントの所有権マニフェスト(tools/datasheet/generated/job_advancements.json)。前回このマニフェストが持っていて
# 今回の出力に無いファイルだけを消す(持っていないファイル・data/test/advancement/job_tree の外には触れない)。
# 古いマニフェストの項目は、書き換える前にここで確かめる(文字列・.json・job_tree の中に解決できることの3つ)
$advManifestRel = 'generated\job_advancements.json'
$advManifestPath = Join-Path $toolDir $advManifestRel
$advRootFull = (Join-Path $repoRoot ($AdvRoot -replace '/', '\'))
$oldAdvManifest = @()
if (Test-Path -LiteralPath $advManifestPath) {
  $manifestText = [IO.File]::ReadAllText($advManifestPath, [Text.Encoding]::UTF8)
  $parsed = $null
  $parseOk = $true
  try { $parsed = $manifestText | ConvertFrom-Json } catch { $parseOk = $false; Add-Err 'アドバンスメントのマニフェスト' 0 "tools/datasheet/$($advManifestRel -replace '\\','/') が正しいJSONではありません" }
  if ($parseOk) {
    # ConvertFrom-Json はPowerShell5だと要素1つの配列を配列でなく値そのものとして返すことがあるので、
    # ルートが配列かどうかはパース結果でなく元のテキストの形([…])で見る(null・数値・文字列・オブジェクトはどれも配列ではない)
    $trimmed = $manifestText.Trim()
    if (-not ($trimmed.StartsWith('[') -and $trimmed.EndsWith(']'))) {
      Add-Err 'アドバンスメントのマニフェスト' 0 "tools/datasheet/$($advManifestRel -replace '\\','/') のルートは配列([…])にしてください"
    } elseif ($trimmed -match '^\[\s*\]$') {
      # 要素が無い配列(空配列は正しく有効)。テキストの形で「空」と確かめてからは解析結果を見ずに項目無しとする
    } else {
      foreach ($entry in @($parsed)) {
        if ($entry -isnot [string]) { Add-Err 'アドバンスメントのマニフェスト' 0 "tools/datasheet/$($advManifestRel -replace '\\','/') の項目は文字列にしてください"; continue }
        if (-not $entry.EndsWith('.json')) { Add-Err 'アドバンスメントのマニフェスト' 0 "tools/datasheet/$($advManifestRel -replace '\\','/') の「$entry」は.jsonのパスではありません"; continue }
        $resolved = $null
        try { $resolved = [IO.Path]::GetFullPath((Join-Path $repoRoot ($entry -replace '/', '\'))) } catch { $resolved = $null }
        if ($null -eq $resolved -or -not $resolved.StartsWith($advRootFull + '\', [StringComparison]::OrdinalIgnoreCase)) {
          Add-Err 'アドバンスメントのマニフェスト' 0 "tools/datasheet/$($advManifestRel -replace '\\','/') の「$entry」はdata/test/advancement/job_treeの外を指しています"
          continue
        }
        $oldAdvManifest += $entry
      }
    }
  }
}

# ---------------------------------------------------------------- 特殊素材効果(鍛冶台の改造で武器に付く効果)と特殊合成
#
# 「特殊素材効果」タブは素材1件ごとに1行。種類「特殊」の素材(鍛冶場でも使う)はすべて要り、種類「素材」の素材は鍛冶台の改造だけで使う。
#   right_click: 「魔法構成」タブのidと倍率の範囲。on_hit × buff: 当たった相手に付けるバフ
#   ほか: 効果の種類は enchant/fx/kind/<種類>.mcfunction があるもの(常時は stat だけ)。レベルごとの中身と説明文をここで作っておく
$MaterialEffectOn = [ordered]@{ always = 'stat'; on_hit = 'hit'; on_crit = 'crit'; on_kill = 'kill'; on_hurt = 'hurt' }
$MaterialEffectTriggers = @('right_click') + @($MaterialEffectOn.Keys)
$FxParams = @{}
foreach ($f in Get-ChildItem (Join-Path $fnRoot 'enchant\fx\kind') -Filter *.mcfunction) { $FxParams[$f.BaseName] = @(Macro-Args ([IO.File]::ReadAllText($f.FullName, [Text.Encoding]::UTF8))) }
$FusionOn = [ordered]@{ vs_buff = 'vs'; while_shield = 'self'; shot = 'shot' }
$FxMaterialKinds = @(@($FxParams.Keys) | Where-Object { -not $FusionOn.Contains($_) } | Sort-Object)

# 説明の {キー} を値に置き換える。使っていないキーが残れば誤り
function Fx-Desc($tab, $row, [string]$desc, $vals) {
  foreach ($k in $vals.Keys) { $desc = $desc.Replace("{$k}", [string]$vals[$k]) }
  if ($desc -match '\{([^}]*)\}') { Add-Err $tab $row "「説明」の {$($Matches[1])} が params にありません" }
  return $desc
}
# params の値の確かめ(効果の種類によらず、キーの名前で決まるもの)
function Check-FxParams($tab, $row, $p) {
  $ok = $true
  foreach ($k in @('buff', 'or', 'buff_id')) { if ($p.Contains($k) -and @($BuffIds) -cnotcontains $p[$k]) { Add-Err $tab $row "params の $k「$($p[$k])」が init/asset/buff/buffs にありません"; $ok = $false } }
  if ($p.Contains('element') -and @($DamageCols.Values) -cnotcontains $p['element']) { Add-Err $tab $row "params の element「$($p['element'])」は $(@($DamageCols.Values) -join ' / ') のどれかにしてください"; $ok = $false }
  foreach ($k in @('percent', 'flat', 'multiplier_min', 'multiplier_max')) { if ($p.Contains($k) -and -not (Check-Int $tab $row "params の $k" $p[$k] 0)) { $ok = $false } }
  foreach ($k in @('stacks', 'seconds')) { if ($p.Contains($k) -and -not (Check-Int $tab $row "params の $k" $p[$k] 1)) { $ok = $false } }
  if ($p.Contains('chance') -and $null -eq (ActionCheck-Int $tab $row 'params の chance' $p['chance'] 0 100)) { $ok = $false }
  return $ok
}
function Check-FxKeys($tab, $row, $p, $need, $optional) {
  $ok = $true
  foreach ($k in $p.Keys) { if ($need -cnotcontains $k -and $optional -cnotcontains $k) { Add-Err $tab $row "「params」のキー「$k」は使えません(使えるのは $((@($need) + @($optional)) -join ' / '))"; $ok = $false } }
  foreach ($k in $need) { if (-not $p.Contains($k)) { Add-Err $tab $row "「params」に $k が要ります"; $ok = $false } }
  return $ok
}
function Fx-Snbt($p) { return @($p.Keys | ForEach-Object { "$($_):$(Snbt-Value ([string]$p[$_]))" }) -join ',' }

$materialEffects = [ordered]@{}
$materialEffectDecls = New-Object System.Collections.Generic.List[string]
$materialEffectDecls.Add('data modify storage test: asset.action.materials set value []')
$alwaysStats = @{}
foreach ($r in $data.special_material_effects) {
  $tab = $Tabs.special_material_effects; $n = $r.__row
  $id = Cell $r '素材'
  if ((@($materials.Keys) -cnotcontains $id) -or (@('special', 'material') -cnotcontains $materials[$id].role)) { Add-Err $tab $n "素材「$id」が「アイテム」タブに種類「特殊」か「素材」としてありません"; continue }
  if ($materialEffects.Contains($id)) { Add-Err $tab $n "素材「$id」の行が重複しています"; continue }
  if ($materials[$id].mod) { Add-Err $tab $n "素材「$id」は「アイテム」タブの「効果」(改造)も書いてあります。どちらか1つにしてください"; continue }
  $trigger = Cell $r '発動条件'; $kind = Cell $r '効果'; $recipe = Cell $r '魔法構成'; $desc = Cell $r '説明'; $max = Cell $r '上限'
  if ($MaterialEffectTriggers -cnotcontains $trigger) { Add-Err $tab $n "「発動条件」($trigger) は $($MaterialEffectTriggers -join ' / ') のどれかにしてください"; continue }
  if ($desc -eq '') { Add-Err $tab $n '「説明」が空です(武器の説明文と作り方の画面に出す文)'; continue }
  if ($max -ne '' -and -not (Check-Int $tab $n '上限' $max 1)) { continue }
  Check-NoDupKeys $tab $n 'params' (Cell $r 'params') ';'
  Check-NoDupKeys $tab $n 'レベルごとの成長' (Cell $r 'レベルごとの成長') ';'
  $p = Parse-Pairs $tab $n 'params' (Cell $r 'params') ';'
  $g = Parse-Pairs $tab $n 'レベルごとの成長' (Cell $r 'レベルごとの成長') ';'
  $isBuff = ($trigger -ceq 'on_hit' -and $kind -ceq 'buff')
  if ($trigger -ceq 'right_click') { $need = @('multiplier_min', 'multiplier_max'); $opt = @(); $grow = @('multiplier') }
  elseif ($isBuff) { $need = @('buff_id', 'stacks', 'chance'); $opt = @(); $grow = @('stacks', 'chance') }
  elseif ($trigger -ceq 'always') { $need = @('stat', 'value'); $opt = @(); $grow = @('value') }
  else {
    if ($FxMaterialKinds -cnotcontains $kind) { Add-Err $tab $n "「効果」($kind) は $($FxMaterialKinds -join ' / ') のどれかにしてください"; continue }
    if ($kind -ceq 'damage' -and @('on_hit', 'on_crit') -cnotcontains $trigger) { Add-Err $tab $n '「効果」damage(相手への追加ダメージ)は 発動条件 on_hit / on_crit だけに書けます'; continue }
    $need = @($FxParams[$kind]); $opt = @('chance'); $grow = @(@($need) + $opt | Where-Object { @('percent', 'flat', 'stacks', 'seconds', 'chance') -ccontains $_ })
  }
  if ($trigger -ceq 'right_click') { if ($kind -ne '') { Add-Err $tab $n '「効果」は 発動条件 right_click の行には書けません(技は「魔法構成」)'; continue } }
  elseif ($trigger -ceq 'always' -and $kind -cne 'stat') { Add-Err $tab $n '発動条件 always の「効果」は stat だけです'; continue }
  if ($trigger -ceq 'right_click') { if ($recipe -eq '' -or (@($actionRecipes.Keys) -cnotcontains $recipe)) { Add-Err $tab $n "「魔法構成」($recipe) が「魔法構成」タブにありません"; continue } }
  elseif ($recipe -ne '') { Add-Err $tab $n '「魔法構成」は 発動条件 right_click の行だけに書けます'; continue }
  if (-not (Check-FxKeys $tab $n $p $need $opt)) { continue }
  if (-not (Check-FxParams $tab $n $p)) { continue }
  $bad = $false
  foreach ($k in @($g.Keys)) {
    if ($grow -cnotcontains $k -or ($trigger -cne 'right_click' -and -not $p.Contains($k))) { Add-Err $tab $n "「レベルごとの成長」のキー「$k」は使えません(この行で使えるのは $($grow -join ' / ') のうち params に書いたもの)"; $bad = $true }
    elseif (-not (Check-Int $tab $n "レベルごとの成長 の $k" $g[$k] 0)) { $bad = $true }
  }
  if ($bad) { continue }
  $head = "id:`"$id`",trigger:`"$trigger`"$(if ($max -ne '') { ",max:$max" })"
  $gs = @($g.Keys | ForEach-Object { "$($_):$($g[$_])" }) -join ','
  if ($trigger -ceq 'right_click') {
    if ([long]$p['multiplier_max'] -lt [long]$p['multiplier_min']) { Add-Err $tab $n "「params」の multiplier_max は multiplier_min 以上にしてください"; continue }
    $first = Fx-Desc $tab $n $desc $p
    $materialEffectDecls.Add("data modify storage test: asset.action.materials append value {$head,recipe:`"$recipe`",multiplier_min:$($p['multiplier_min']),multiplier_max:$($p['multiplier_max']),growth:{$gs}}")
  } elseif ($isBuff) {
    $first = Fx-Desc $tab $n $desc $p
    $materialEffectDecls.Add("data modify storage test: asset.action.materials append value {$head,buff:{id:`"$($p['buff_id'])`",stacks:$($p['stacks']),chance:$($p['chance'])},growth:{$gs}}")
  } else {
    if ($max -eq '') { Add-Err $tab $n '「上限」が要ります(レベルごとの中身を先に作るため)'; continue }
    if ([int]$max -gt 20) { Add-Err $tab $n '「上限」は20以下にしてください'; continue }
    if ($trigger -ceq 'always') {
      Check-Stat $tab $n 'params の stat' $p['stat']
      if (-not (Check-Int $tab $n 'params の value' $p['value'] 0)) { continue }
      if ($alwaysStats.ContainsKey($p['stat'])) { Add-Err $tab $n "ステータス「$($p['stat'])」の always の行が2つあります(1つの武器に両方付くと読めないため)"; continue }
      $alwaysStats[$p['stat']] = $true
    }
    $levels = @(); $first = ''
    for ($lv = 1; $lv -le [int]$max; $lv++) {
      $v = [ordered]@{}
      foreach ($k in $p.Keys) { $v[$k] = if ($g.Contains($k)) { [long]$p[$k] + [long]$g[$k] * ($lv - 1) } else { $p[$k] } }
      if ($v.Contains('chance') -and [long]$v['chance'] -gt 100) { $v['chance'] = 100 }
      $d = Fx-Desc $tab $n $desc $v
      if ($lv -eq 1) { $first = $d }
      $at = $d.IndexOf(': ')
      $text = if ($at -ge 0) { "[{text:`"$(Esc $d.Substring(0, $at + 2))`",color:`"gray`",italic:0b},{text:`"$(Esc $d.Substring($at + 2))`",color:`"aqua`",italic:0b}]" } else { "[{text:`"$(Esc $d)`",color:`"aqua`",italic:0b}]" }
      $body = if ($trigger -ceq 'always') { "type:`"$($v['stat'])`",value:$($v['value'])" } else { "kind:`"$kind`",$(Fx-Snbt $v)" }
      $levels += "{$body,text:$text}"
    }
    $materialEffectDecls.Add("data modify storage test: asset.action.materials append value {$head,on:`"$($MaterialEffectOn[$trigger])`",fx:[$($levels -join ',')]}")
  }
  $materialEffects[$id] = @{ first = $first }
}
foreach ($id in $specialMaterialIds) { if (-not $materialEffects.Contains($id)) { Add-Err $Tabs.special_material_effects 0 "特殊素材「$id」の行がありません(すべての特殊素材に効果の定義が要ります)" } }

# 特殊合成: 決まった2本(武器のidか、ほかの特殊合成のid)と、どちらかに付いた「必要な改造」で成り立つ合成。
# 結果は特殊素材と同じ形で asset.action.materials にも入れ、武器の記録(test.specials)から効果と説明文を作る
$materialEffectDecls.Add('data modify storage test: asset.fusions set value []')
$fusionIds = @($data.fusions | ForEach-Object { Cell $_ 'id' })
$fusionSeen = @{}
foreach ($r in $data.fusions) {
  $tab = $Tabs.fusions; $n = $r.__row
  $id = Cell $r 'id'
  if (-not (Check-Id $tab $n 'id' $id)) { continue }
  if ($fusionSeen.ContainsKey($id)) { Add-Err $tab $n "id「$id」が重複しています"; continue }
  $fusionSeen[$id] = $true
  if ($materials.Contains($id)) { Add-Err $tab $n "id「$id」は素材のidと重なっています"; continue }
  $name = Cell $r '名前'; $need = Cell $r '必要な改造'; $kind = Cell $r '効果'; $desc = Cell $r '説明'; $hint = Cell $r 'ヒント'
  if ($name -eq '' -or $desc -eq '' -or $hint -eq '') { Add-Err $tab $n '「名前」「説明」「ヒント」は全部書いてください'; continue }
  $ab = @(); $bad = $false
  foreach ($c in @('武器1', '武器2')) {
    $w = Cell $r $c
    if ($weaponIds.ContainsKey($w)) { $ab += "{weapon_id:`"$w`"}" }
    elseif ($fusionIds -ccontains $w -and $w -cne $id) { $ab += "{specials:[{id:`"$w`"}]}" }
    else { Add-Err $tab $n "「$c」($w) が「武器」タブにも、ほかの特殊合成にもありません"; $bad = $true }
  }
  if (-not $materialEffects.Contains($need)) { Add-Err $tab $n "「必要な改造」($need) が「特殊素材効果」タブにありません"; $bad = $true }
  if (-not $FusionOn.Contains($kind)) { Add-Err $tab $n "「効果」($kind) は $(@($FusionOn.Keys) -join ' / ') のどれかにしてください"; $bad = $true }
  if ($bad) { continue }
  Check-NoDupKeys $tab $n 'params' (Cell $r 'params') ';'
  $p = Parse-Pairs $tab $n 'params' (Cell $r 'params') ';'
  if ($kind -ceq 'shot') { $fxNeed = @('recipe', 'percent') } else { $fxNeed = @($FxParams[$kind]) }
  if ($kind -ceq 'vs_buff' -and -not $p.Contains('or') -and $p.Contains('buff')) { $p['or'] = $p['buff'] }
  if (-not (Check-FxKeys $tab $n $p $fxNeed @())) { continue }
  if (-not (Check-FxParams $tab $n $p)) { continue }
  if ($p.Contains('recipe') -and @($actionRecipes.Keys) -cnotcontains $p['recipe']) { Add-Err $tab $n "params の recipe($($p['recipe'])) が「魔法構成」タブにありません"; continue }
  $text = "[{text:`"$(Esc $name): `",color:`"light_purple`",italic:0b},{text:`"$(Esc (Fx-Desc $tab $n $desc $p))`",color:`"aqua`",italic:0b}]"
  $body = if ($kind -ceq 'shot') { '' } else { "kind:`"$kind`",$(Fx-Snbt $p)," }
  $extra = if ($kind -ceq 'shot') { ",recipe:`"$($p['recipe'])`",multiplier_min:$($p['percent']),multiplier_max:$($p['percent'])" } else { '' }
  $materialEffectDecls.Add("data modify storage test: asset.action.materials append value {id:`"$id`",trigger:`"$(if ($kind -ceq 'shot') { 'shot' } else { 'fusion' })`",max:1$extra,on:`"$($FusionOn[$kind])`",fx:[{$($body)text:$text}]}")
  $materialEffectDecls.Add("data modify storage test: asset.fusions append value {id:`"$id`",name:`"$(Esc $name)`",a:$($ab[0]),b:$($ab[1]),need:`"$need`",hint:`"$(Esc $hint)`"}")
}

# ---------------------------------------------------------------- バフの数値(時間・最大段数・間隔と、効果の関数に渡す params)

$buffDecls = New-Object System.Collections.Generic.List[string]
$buffSeen = @{}
$buffInterval = @{}   # バフid => 「間隔」(空なら間隔なし)。「バフ効果」タブの interval の行で使う
# 掛け直したときの時間の持ち方。independent=段ごとに別の時間 / refresh_all=掛け直しで全部の時間を戻す
$StackLifetimes = @('independent', 'refresh_all')
foreach ($r in $data.buff_values) {
  $tab = $Tabs.buff_values; $n = $r.__row
  $id = Cell $r 'バフ'
  if ($BuffIds -notcontains $id) { Add-Err $tab $n "バフ「$id」が init/asset/buff/buffs にありません"; continue }
  if ($buffSeen.ContainsKey($id)) { Add-Err $tab $n "バフ「$id」が重複しています"; continue }
  $buffSeen[$id] = $true
  $dur = Cell $r '時間'; $max = Cell $r '最大段数'; $iv = Cell $r '間隔'
  [void](Check-Int $tab $n '時間' $dur 1)
  [void](Check-Int $tab $n '最大段数' $max 1)
  $vals = "duration:$dur,max_stacks:$max"
  # 間隔は効果の表に interval の行があるバフだけに要る(下の「バフ効果」で調べる)
  if ($iv -ne '') { if (Check-Int $tab $n '間隔' $iv 1) { $vals += ",interval:$iv" } }
  $buffInterval[$id] = $iv
  # 「時間更新」は後から足した列なので、列ごと無いシートでも通るように(空なら refresh_all)
  $life = Cell $r '時間更新'
  if ($life -eq '') { $life = 'refresh_all' }
  if ($StackLifetimes -cnotcontains $life) { Add-Err $tab $n "「時間更新」($life) は $($StackLifetimes -join ' / ') のどちらかにしてください" }
  else { $vals += ",stack_lifetime:`"$life`"" }
  # 関数の行が呼ぶ buff/on/<event>/<id>の $(…) が必要な params。値は表示の単位で書き、×100して渡す
  $need = @()
  foreach ($f in Get-ChildItem (Join-Path $fnRoot 'buff\on') -Recurse -Filter "$id.mcfunction") { $need += Macro-Args ([IO.File]::ReadAllText($f.FullName, [Text.Encoding]::UTF8)) }
  $params = Parse-Pairs $tab $n 'params' (Cell $r 'params') ';'
  foreach ($k in ($need | Select-Object -Unique)) { if (-not $params.Contains($k)) { Add-Err $tab $n "バフ「$id」には params の $k が必要です" } }
  $ps = @($params.Keys | ForEach-Object { "$($_):$(To-Internal $tab $n 'params' $params[$_])" }) -join ','
  $buffDecls.Add("data modify storage test: asset.buff.types[{id:`"$id`"}] merge value {$vals,params:{$ps}}")
}
foreach ($id in $BuffIds) { if (-not $buffSeen.ContainsKey($id)) { Add-Err $Tabs.buff_values 0 "バフ「$id」の行がありません(すべてのバフに 時間 と 最大段数 が要ります)" } }

# ---------------------------------------------------------------- バフ効果(バフごとの効果の一覧)
#
# 1つのバフに何行でも書ける。行の順がそのまま効果の順になる。
# test:buff/runtime が段ごとにこの行を動かす(stat は掛かっている間、ほかは指定のイベントで)

# 関数・関数タグは実際にあるものだけ使える
$FunctionIds = New-Object System.Collections.Generic.List[string]
$FunctionTagIds = New-Object System.Collections.Generic.List[string]
foreach ($ns in Get-ChildItem (Join-Path $repoRoot 'data') -Directory) {
  $fnDir = Join-Path $ns.FullName 'function'
  # magic/.mcfunction のように名前が空のものは test:magic/ になる
  if (Test-Path $fnDir) {
    foreach ($f in Get-ChildItem $fnDir -Recurse -Filter *.mcfunction) {
      $FunctionIds.Add("$($ns.Name):" + ($f.FullName.Substring($fnDir.Length + 1) -replace '\\', '/' -replace '\.mcfunction$', ''))
    }
  }
  $tagDir = Join-Path $ns.FullName 'tags\function'
  if (Test-Path $tagDir) {
    foreach ($f in Get-ChildItem $tagDir -Recurse -Filter *.json) {
      $FunctionTagIds.Add("$($ns.Name):" + ($f.FullName.Substring($tagDir.Length + 1) -replace '\\', '/' -replace '\.json$', ''))
    }
  }
}
# 効果の式で見られるステータス。今のHP・MPは参照だけで、stat の対象にはできない(buff-effects.ps1 が止める)
$BuffStats = @($BaseStats) + @('hp', 'mp')
$BuffEffectKinds = @('stat', 'function', 'heal', 'damage')
$BuffEffectEvents = @('apply', 'interval', 'timer', 'expire')

$buffEffects = @{}
foreach ($r in $data.buff_effects) {
  $tab = $Tabs.buff_effects; $n = $r.__row
  $id = Cell $r 'バフ'; $kind = Cell $r '効果'; $event = Cell $r 'イベント'
  if ($BuffIds -notcontains $id) { Add-Err $tab $n "バフ「$id」が init/asset/buff/buffs にありません"; continue }
  if ($BuffEffectKinds -cnotcontains $kind) { Add-Err $tab $n "「効果」($kind) は $($BuffEffectKinds -join ' / ') のどれかにしてください"; continue }
  if ($kind -eq 'stat') {
    # stat は掛かっている間ずっと効くものなので、イベントでは呼ばない
    if ($event -ne '') { Add-Err $tab $n '効果「stat」の行は「イベント」を空にしてください(掛かっている間ずっと効きます)'; continue }
  }
  elseif ($BuffEffectEvents -cnotcontains $event) { Add-Err $tab $n "「イベント」($event) は $($BuffEffectEvents -join ' / ') のどれかにしてください"; continue }
  if ($event -eq 'interval' -and -not $buffInterval[$id]) { Add-Err $tab $n "イベント「interval」には、バフ「$id」の「間隔」(「バフの数値」タブ)が要ります"; continue }
  if ($event -eq 'timer' -and $buffsBody -cnotmatch ('\{id:"' + $id + '"[^\r\n]*timers:\[')) { Add-Err $tab $n "イベント「timer」には、init/asset/buff/buffs のバフ「$id」に timers が要ります"; continue }
  try {
    $rec = ConvertFrom-BuffEffect -Kind $kind -Param (Cell $r 'params') -Stats $BuffStats -FunctionIds $FunctionIds -FunctionTagIds $FunctionTagIds
  } catch { Add-Err $tab $n $_.Exception.Message; continue }
  if ($event -ne '') { $rec['event'] = $event }
  if (-not $buffEffects.ContainsKey($id)) { $buffEffects[$id] = New-Object System.Collections.Generic.List[object] }
  $buffEffects[$id].Add($rec)
}
# 順序付きの表をそのままJSONにしたものはSNBTとしても読める(数は int、真偽は true/false のまま)
foreach ($id in $BuffIds) {
  # 効果の無いバフを黙って通すと、生成し直したときに effects が消えるだけになる
  if (-not $buffEffects.ContainsKey($id)) { Add-Err $Tabs.buff_effects 0 "バフ「$id」の効果の行がありません(すべてのバフに1行以上が要ります)"; continue }
  $snbt = ConvertTo-Json -InputObject ([ordered]@{ effects = [object[]]$buffEffects[$id] }) -Depth 20 -Compress
  $buffDecls.Add("data modify storage test: asset.buff.types[{id:`"$id`"}] merge value $snbt")
}

# ---------------------------------------------------------------- プレイヤー初期値(初めて入ったときの能力値。表示の単位)

$baseLines = New-Object System.Collections.Generic.List[string]
$baseSeen = @{}
$growthPairs = New-Object System.Collections.Generic.List[string]
foreach ($r in $data.player_base) {
  $tab = $Tabs.player_base; $n = $r.__row
  $s = Cell $r 'ステータス'; $v = Cell $r '値'
  if ($BaseStats -notcontains $s) { Add-Err $tab $n "ステータス「$s」はありません(使えるもの: $($BaseStats -join ' / '))"; continue }
  if ($baseSeen.ContainsKey($s)) { Add-Err $tab $n "ステータス「$s」が重複しています"; continue }
  $baseSeen[$s] = $true
  $iv = To-Internal $tab $n '値' $v
  if ($BigStats -contains $s) {
    $b = Split-Big $tab $n '値' $iv
    $baseLines.Add("scoreboard players set @s test.status.base.$s.hi $($b.hi)")
    $baseLines.Add("scoreboard players set @s test.status.base.$s.lo $($b.lo)")
  } else { $baseLines.Add("scoreboard players set @s test.status.base.$s $iv") }
  # レベル成長: 1レベルごとの加算量(表示の単位、空欄は0)。test:status/level_bonus が ×(レベル−1) する
  $g = Cell $r 'レベル成長'
  if ($g -eq '') { $g = '0' }
  if ($g -match '^-') { Add-Err $tab $n "「レベル成長」($g) は0以上にしてください"; continue }
  $growthPairs.Add("$($s):$(To-Internal $tab $n 'レベル成長' $g)")
}
foreach ($s in $BaseStats) { if (-not $baseSeen.ContainsKey($s)) { Add-Err $Tabs.player_base 0 "ステータス「$s」の行がありません" } }

# ---------------------------------------------------------------- 定数(キーは決まっていて、すべて必須)

$ConfigKeys = [ordered]@{ turn_time = 1; turn_warn = 0; enemy_delay = 1; accessory_limit = 0; machine_fuel_max = 1; machine_tank_max = 1
  factory_plot_size = 16; factory_plot_spacing = 16; factory_floor_y = -63; factory_top_y = -62
  factory_return_x = -29999999; factory_return_y = -64; factory_return_z = -29999999
  magic_fan_angle = 1; magic_root_limit = 1; magic_root_max_alive = 1
  enchant_material_count = 1; enchant_xp_levels = 0; enchant_count_1 = 0; enchant_count_2 = 0; enchant_count_3 = 0
  fuse_xp_levels = 0; revive_radius = 1; revive_seconds = 1; revive_percent = 1; flee_grace = 0; shield_cap = 1; aura_radius = 1; aura_cap = 1; altar_radius = 1; altar_leave = 1; aspect_start = 0
  enemy_drop_per_level = 0; equip_rare5_per_level = 0; equip_rare5_max = 0; equip_rare4_base = 0; equip_rare4_per_level = 0; equip_rare45_max = 0 }   # キー => 最小値
# 文字列の定数(キー => 何のidか)。値は検証してから "…" で囲んで書く
$ConfigStrKeys = [ordered]@{ enchant_material = '素材' }
$constCfg = [ordered]@{}
foreach ($r in $data.config) {
  $tab = $Tabs.config; $n = $r.__row
  $k = Cell $r 'キー'; $v = Cell $r '値'
  if ($ConfigStrKeys.Contains($k)) {
    if ($constCfg.Contains($k)) { Add-Err $tab $n "キー「$k」が重複しています"; continue }
    if (-not $materials.Contains($v)) { Add-Err $tab $n "キー「$k」の値「$v」が「アイテム」タブの素材にありません"; continue }
    $constCfg[$k] = "`"$v`""; continue
  }
  if (-not $ConfigKeys.Contains($k)) { Add-Err $tab $n "キー「$k」はありません(使えるもの: $(@($ConfigKeys.Keys) -join ' / '))"; continue }
  if ($constCfg.Contains($k)) { Add-Err $tab $n "キー「$k」が重複しています"; continue }
  if (Check-Int $tab $n $k $v $ConfigKeys[$k]) { $constCfg[$k] = $v }
}
foreach ($k in @($ConfigKeys.Keys) + @($ConfigStrKeys.Keys)) { if (-not $constCfg.Contains($k)) { Add-Err $Tabs.config 0 "キー「$k」の行がありません" } }
# 落とした装備のレア度は 1〜100 の抽選で分けるので、確率は100以下で、5の上限は4と5を合わせた上限以下
foreach ($k in @('equip_rare5_max', 'equip_rare4_base', 'equip_rare45_max')) { if ($constCfg.Contains($k) -and [int]$constCfg[$k] -gt 100) { Add-Err $Tabs.config 0 "キー「$k」は100以下にしてください" } }
if ($constCfg.Contains('equip_rare5_max') -and $constCfg.Contains('equip_rare45_max') -and [int]$constCfg.equip_rare5_max -gt [int]$constCfg.equip_rare45_max) { Add-Err $Tabs.config 0 'equip_rare5_max は equip_rare45_max 以下にしてください' }
if ($constCfg.Contains('enchant_count_1') -and $constCfg.Contains('enchant_count_2') -and $constCfg.Contains('enchant_count_3') -and ([int]$constCfg.enchant_count_1 + [int]$constCfg.enchant_count_2 + [int]$constCfg.enchant_count_3) -lt 1) { Add-Err $Tabs.config 0 'enchant_count_1〜3(エンチャントが付く数の重み)の合計を1以上にしてください' }

# ---------------------------------------------------------------- エンチャント

# 種類: enchant/kind/<種類>.mcfunction があるもの。必要な params はその関数の $(…) から読む(lv はレベルで、こちらが渡す)
$EnchantParams = @{}
foreach ($f in Get-ChildItem (Join-Path $fnRoot 'enchant\kind') -Filter *.mcfunction) {
  $EnchantParams[$f.BaseName] = @(Macro-Args ([IO.File]::ReadAllText($f.FullName, [Text.Encoding]::UTF8)))
}
$EnchantTargets = [ordered]@{ '武器' = @('weapon'); '魔法' = @('magic'); '両方' = @('weapon', 'magic') }
$enchantDecls = New-Object System.Collections.Generic.List[string]
$enchantPool = [ordered]@{ weapon = (New-Object System.Collections.Generic.List[string]); magic = (New-Object System.Collections.Generic.List[string]) }
$enchantTotal = [ordered]@{ weapon = 0; magic = 0 }
$enchantIds = @{}
foreach ($r in $data.enchants) {
  $tab = $Tabs.enchants; $n = $r.__row
  $id = Cell $r 'id'
  if (-not (Check-Id $tab $n 'id' $id)) { continue }
  if ($enchantIds.ContainsKey($id)) { Add-Err $tab $n "id「$id」が重複しています"; continue }
  $enchantIds[$id] = $true
  $name = Cell $r '名前'; $target = Cell $r '対象'; $w = Cell $r '重み'; $max = Cell $r '上限'; $kind = Cell $r '種類'
  if ($name -eq '') { Add-Err $tab $n '「名前」が空です' }
  if (-not $EnchantTargets.Contains($target)) { Add-Err $tab $n "「対象」($target) は $(@($EnchantTargets.Keys) -join ' / ') のどれかにしてください"; continue }
  if (-not (Check-Int $tab $n '重み' $w 1)) { continue }
  if (-not (Check-Int $tab $n '上限' $max 1)) { continue }
  if (-not $EnchantParams.ContainsKey($kind)) { Add-Err $tab $n "種類「$kind」の関数 enchant/kind/$kind.mcfunction がありません(今あるもの: $(@($EnchantParams.Keys) -join ' / '))"; continue }
  $params = Parse-Pairs $tab $n 'params' (Cell $r 'params') ';'
  foreach ($need in $EnchantParams[$kind]) { if (-not $params.Contains($need)) { Add-Err $tab $n "種類「$kind」には params の $need が必要です" } }
  if ($params.Contains('buff') -and $BuffIds -notcontains $params['buff']) { Add-Err $tab $n "params の buff「$($params['buff'])」が init/asset/buff/buffs にありません" }
  if ($params.Contains('element') -and @($DamageCols.Values) -notcontains $params['element']) { Add-Err $tab $n "params の element「$($params['element'])」は $(@($DamageCols.Values) -join ' / ') のどれかにしてください" }
  foreach ($k in @('percent', 'blocks', 'targets', 'rate', 'ticks', 'stacks', 'chance', 'amount')) { if ($params.Contains($k)) { [void](Check-Int $tab $n "params の $k" $params[$k] 0) } }
  $ps = @($params.Keys | ForEach-Object { "$($_):$(Snbt-Value $params[$_])" }) -join ','
  $tgt = $EnchantTargets[$target]
  $enchantDecls.Add("data modify storage test: asset.enchant.$id set value {id:`"$id`",name:`"$(Esc $name)`",target:`"$($tgt -join '_')`",weight:$w,max:$max,kind:`"$kind`",params:{$ps}}")
  foreach ($t in $tgt) { $enchantTotal[$t] += [int]$w; $enchantPool[$t].Add("{id:`"$id`",upto:$($enchantTotal[$t])}") }
}
foreach ($t in $enchantTotal.Keys) { if ($enchantTotal[$t] -lt 1) { Add-Err $Tabs.enchants 0 "対象が「$t」に当たる行がありません(エンチャント台で付けるものが無くなります)" } }
if ($constCfg.Contains('turn_time') -and $constCfg.Contains('turn_warn') -and [int]$constCfg.turn_warn -ge [int]$constCfg.turn_time) { Add-Err $Tabs.config 0 'turn_warn(予告の残り秒数)は turn_time(制限時間)より小さくしてください' }
# 工場の区画: チャンクの境目にそろえる(forceload をチャンク単位で行うため)。区画どうしが重ならず、天井が建築の上限(319)を超えないこと
if ($constCfg.Contains('factory_plot_size') -and [int]$constCfg.factory_plot_size % 16 -ne 0) { Add-Err $Tabs.config 0 'factory_plot_size(区画の大きさ)は16の倍数にしてください(チャンクの境目にそろえるため)' }
if ($constCfg.Contains('factory_plot_spacing') -and [int]$constCfg.factory_plot_spacing % 16 -ne 0) { Add-Err $Tabs.config 0 'factory_plot_spacing(区画の間隔)は16の倍数にしてください' }
if ($constCfg.Contains('factory_plot_size') -and $constCfg.Contains('factory_plot_spacing') -and [int]$constCfg.factory_plot_spacing -lt [int]$constCfg.factory_plot_size) { Add-Err $Tabs.config 0 'factory_plot_spacing(区画の間隔)は factory_plot_size(区画の大きさ)以上にしてください' }
if ($constCfg.Contains('factory_floor_y') -and $constCfg.Contains('factory_top_y') -and [int]$constCfg.factory_top_y -le [int]$constCfg.factory_floor_y) { Add-Err $Tabs.config 0 'factory_top_y(建築できる一番上)は factory_floor_y(床)より上にしてください' }
if ($constCfg.Contains('factory_top_y') -and [int]$constCfg.factory_top_y -gt 318) { Add-Err $Tabs.config 0 'factory_top_y は 318 以下にしてください(その1つ上に天井を置くため)' }

# ---------------------------------------------------------------- 採掘(原石・鉱山・ツルハシ)

# 「1 2 3」のように空白で区切った整数を $count 個読む。誤りなら $null
function Parse-Ints($tab, $row, $col, [string]$text, [int]$count, [string]$example) {
  $parts = @($text.Trim() -split '\s+' | Where-Object { $_ -ne '' })
  if ($parts.Count -ne $count) { Add-Err $tab $row "「$col」は整数を $count 個、空白で区切って書いてください(例: $example)"; return $null }
  foreach ($p in $parts) { if ($p -notmatch '^-?\d+$') { Add-Err $tab $row "「$col」の $p が整数ではありません"; return $null } }
  return ,([long[]]$parts)
}

# 原石: asset.ore.<id> = {item, model, name}。元のアイテム(item)は素材と同じく $CommonBaseItem に揃え、見た目だけを item_model で変える。
# 目印(鉱石ブロックのルートテーブル)も同じ形にする。「アイテム」列は見た目(item_model)に使うアイテム
$ores = [ordered]@{}
$oreDecls = New-Object System.Collections.Generic.List[string]
foreach ($r in $data.ores) {
  $tab = $Tabs.ores; $n = $r.__row
  $id = Cell $r 'id'
  if (-not (Check-Id $tab $n 'id' $id)) { continue }
  if ($ores.Contains($id)) { Add-Err $tab $n "id「$id」が重複しています"; continue }
  $name = Cell $r '名前'; $item = Cell $r 'アイテム'
  if ($name -eq '') { Add-Err $tab $n '「名前」が空です' }
  if ($item -notmatch $ItemPattern) { Add-Err $tab $n "「アイテム」($item) がアイテムidの形ではありません" }
  $model = if ($item -match ':') { $item } else { "minecraft:$item" }
  $ores[$id] = @{ name = $name; model = $model }
  $oreDecls.Add("data modify storage test: asset.ore.$id set value {item:`"$CommonBaseItem`",model:`"$model`",name:`"$(Esc $name)`"}")
  $oreDecls.Add("data modify storage test: asset.ore_ids append value `"$id`"")
}

# 鉱山: asset.mine.<id> = {name, area, entrance, interval}。鉱山は場所(範囲・入口・リセット間隔)だけを持つ。
# 中で掘れるものは、範囲の中に置いた鉱脈のアマスタ(tag=mine_vein, data.vein)が決め、リセットでその位置に鉱脈を置き直す
$mines = [ordered]@{}
$mineDecls = New-Object System.Collections.Generic.List[string]
foreach ($r in $data.mines) {
  $tab = $Tabs.mines; $n = $r.__row
  $errBefore = $Errors.Count
  $id = Cell $r 'id'
  if (-not (Check-Id $tab $n 'id' $id)) { continue }
  if ($mines.Contains($id)) { Add-Err $tab $n "id「$id」が重複しています"; continue }
  $name = Cell $r '名前'; $iv = Cell $r 'リセット間隔'; if ($iv -eq '') { $iv = '0' }
  if ($name -eq '') { Add-Err $tab $n '「名前」が空です' }
  [void](Check-Int $tab $n 'リセット間隔' $iv 0)

  $area = Parse-Ints $tab $n '範囲' (Cell $r '範囲') 6 '100 30 200 140 70 240'
  $ent = Parse-Ints $tab $n '入口' (Cell $r '入口') 3 '98 40 220'

  if ($Errors.Count -gt $errBefore) { continue }
  # 範囲は小さい方の角と、そこからの幅(セレクターの dx/dy/dz)にしておく
  $x1 = [Math]::Min($area[0], $area[3]); $y1 = [Math]::Min($area[1], $area[4]); $z1 = [Math]::Min($area[2], $area[5])
  $dx = [Math]::Abs($area[3] - $area[0]); $dy = [Math]::Abs($area[4] - $area[1]); $dz = [Math]::Abs($area[5] - $area[2])
  $mines[$id] = $true
  $mineDecls.Add("data modify storage test: asset.mine.$id set value {name:`"$(Esc $name)`",area:{x1:$x1,y1:$y1,z1:$z1,dx:$dx,dy:$dy,dz:$dz},entrance:{x:$($ent[0]),y:$($ent[1]),z:$($ent[2])},interval:$iv}")
  $mineDecls.Add("data modify storage test: asset.mine_ids append value `"$id`"")
}

# 鉱脈: asset.vein.<id> = {block, ore, rank, weights:[{rare,weight}], weight_total, structure}。どの鉱山にでも、いくつでも置ける
# (置くのは鉱脈のアマスタ。鉱山をリセットすると、アマスタの位置に structure を置き直す)。
# 鉱石ブロックは鉱脈ごとに別のもの(そのブロックのルートテーブルを上書きするため、マップ全体に効く)
$BlockPattern = '^(minecraft:)?[a-z0-9_]+$'
# 機械に使うブロック(手書きのタグ data/test/tags/block/machine_{cores,inputs,outputs}.json)。
# 筐体(下の「筐体」タブ)・鉱脈の鉱石ブロックには使えない(機械の形の判定が混ざるのと、ルートテーブルを上書きし合うため)
$MachineBlocks = @()
foreach ($t in @('machine_cores','machine_inputs','machine_outputs')) {
  $tp = Join-Path $repoRoot "data\test\tags\block\$t.json"
  if (-not (Test-Path $tp)) { continue }
  $tj = [IO.File]::ReadAllText($tp, [Text.Encoding]::UTF8) | ConvertFrom-Json
  foreach ($v in $tj.values) { if ("$v" -notmatch '^#') { $MachineBlocks += ("$v" -replace '^minecraft:', '') } }
}

# 筐体: asset.casing.<id> = {block, name, speed, by_bonus, fuel_use}。機械(3×3×3)の外側に使うブロックで、
# 全部同じ種類のときだけ機械が完成する。種類で処理速度(%)・副産物の確率に足す値(%)・1回の燃料の量(%、100で1回分)が変わる。
# アイテムは asset.machine_item.casing_<id>(kind "place")として出し、ブロックのルートテーブルで同じものを落とす
$blockLoot = [ordered]@{}   # data/minecraft 配下の相対パス => JSON(筐体と鉱脈の鉱石ブロック)
# アイテムの版(init/asset/item/version)。工場で壊した機械の部品は、item/machine/build で作るもの(test:item/ver/stamp で版が付く)と
# 重なるよう同じ ver を持つ(JSON の数は byte になるので、custom_data は SNBT の文字列で書いて int にする)。手書きの dropper / dispenser のルートテーブルも同じ版でなければエラーにする
$ItemVerMatch = [regex]::Match((Read-Fn 'init\asset\item\version.mcfunction'), '(?m)^scoreboard players set #item_ver test\.constant (\d+)')
if (-not $ItemVerMatch.Success) { Add-Err 'init/asset/item/version' 0 '#item_ver test.constant を設定する行がありません' }
$ItemVer = if ($ItemVerMatch.Success) { [int]$ItemVerMatch.Groups[1].Value } else { 0 }
foreach ($hb in @('dropper', 'dispenser')) {
  $hp = Join-Path $repoRoot "data\minecraft\loot_table\blocks\$hb.json"
  if (-not ([IO.File]::ReadAllText($hp, [Text.Encoding]::UTF8) -match "ver:$ItemVer\b")) { Add-Err "data/minecraft/loot_table/blocks/$hb.json" 0 "custom_data に ver:$ItemVer がありません(アイテムの版を上げたら、手書きのこのルートテーブルも同じ版にする)" }
}
$casings = [ordered]@{}
$casingDecls = New-Object System.Collections.Generic.List[string]
$casingBlocks = @{}
foreach ($r in $data.casings) {
  $tab = $Tabs.casings; $n = $r.__row
  $errBefore = $Errors.Count
  $id = Cell $r 'id'
  if (-not (Check-Id $tab $n 'id' $id)) { continue }
  if ($casings.Contains($id)) { Add-Err $tab $n "id「$id」が重複しています"; continue }
  $name = Cell $r '名前'; $block = Cell $r 'ブロック'; $sp = Cell $r '処理速度'; $bb = Cell $r '副産物の確率'; $fu = Cell $r '燃料の消費量'
  if ($bb -eq '') { $bb = '0' }
  if ($name -eq '') { Add-Err $tab $n '「名前」が空です' }
  $bid = ''
  if ($block -notmatch $BlockPattern) { Add-Err $tab $n "「ブロック」($block) はバニラのブロックのid(例: waxed_cut_copper)にしてください" }
  else {
    $bid = $block -replace '^minecraft:', ''
    if ($bid -eq 'red_shulker_box') { Add-Err $tab $n '「ブロック」に red_shulker_box は使えません(アイテムを渡す仕組みで使っているため)' }
    elseif ($MachineBlocks -contains $bid) { Add-Err $tab $n "「ブロック」に $bid は使えません(機械の核・搬入口・搬出口に使っているため)" }
    elseif ($casingBlocks.ContainsKey($bid)) { Add-Err $tab $n "ブロック「$bid」は筐体「$($casingBlocks[$bid])」でも使われています" }
    else { $casingBlocks[$bid] = $id }
  }
  [void](Check-Int $tab $n '処理速度' $sp 1)
  [void](Check-Int $tab $n '副産物の確率' $bb 0)
  [void](Check-Int $tab $n '燃料の消費量' $fu 1)
  if ($Errors.Count -gt $errBefore) { continue }
  $casings[$id] = @{ block = $bid; name = $name }
  $casingDecls.Add("data modify storage test: asset.casing.$id set value {block:`"minecraft:$bid`",name:`"$(Esc $name)`",speed:$sp,by_bonus:$bb,fuel_use:$fu}")
  $casingDecls.Add("data modify storage test: asset.casing_ids append value `"$id`"")
  $casingDecls.Add("data modify storage test: asset.machine_item.casing_$id set value {item:`"minecraft:$bid`",name:`"$(Esc $name)`",kind:`"place`"}")
  $casingDecls.Add("data modify storage test: asset.machine_item_ids append value `"casing_$id`"")
}
if ($casings.Count -eq 0) { Add-Err $Tabs.casings 0 '筐体が1つもありません(機械を組み立てられなくなります)' }
foreach ($cid in $casings.Keys) { $MachineBlocks += $casings[$cid].block }
# 筐体のブロックのルートテーブル: 工場(test:factory)の中で壊すと、item/machine/build で作るものと同じ筐体のアイテム
# (custom_data と名前)を1個落とす。工場の外ではバニラと同じく、そのブロックが落ちる(爆発で壊れたときは落ちないこともある)
foreach ($cid in $casings.Keys) {
  $c = $casings[$cid]
  $blockLoot["loot_table\blocks\$($c.block).json"] = @"
{
  "type": "minecraft:block",
  "pools": [
    {
      "rolls": 1,
      "entries": [
        {
          "type": "minecraft:alternatives",
          "children": [
            {
              "type": "minecraft:item",
              "name": "minecraft:$($c.block)",
              "condition": {
                "type": "minecraft:location_check",
                "predicate": {"dimension": "test:factory"}
              },
              "modifier": [
                {
                  "type": "minecraft:set_components",
                  "components": {
                    "minecraft:custom_data": "{test:{machine_item:\"casing_$cid\",ver:$ItemVer}}",
                    "minecraft:custom_name": {"text": $(Json-Str $c.name), "italic": false}
                  }
                }
              ]
            },
            {
              "type": "minecraft:item",
              "name": "minecraft:$($c.block)",
              "condition": {"type": "minecraft:survives_explosion"}
            }
          ]
        }
      ]
    }
  ]
}
"@ -replace "`r", ''
}
$StructurePattern = '^[a-z0-9_.-]+:[a-z0-9_./-]+$'
$veins = [ordered]@{}
$veinDecls = New-Object System.Collections.Generic.List[string]
$blockOwner = @{}
foreach ($r in $data.veins) {
  $tab = $Tabs.veins; $n = $r.__row
  $errBefore = $Errors.Count
  $id = Cell $r 'id'
  if (-not (Check-Id $tab $n 'id' $id)) { continue }
  if ($veins.Contains($id)) { Add-Err $tab $n "id「$id」が重複しています"; continue }
  $block = Cell $r '鉱石ブロック'; $ore = Cell $r '原石'; $rank = Cell $r '必要ランク'; $struct = Cell $r '構造物'
  if ($struct -notmatch $StructurePattern) { Add-Err $tab $n "「構造物」($struct) は <名前空間>:<パス> の形で書いてください(例: test:vein/copper_vein)" }

  $bid = ''
  if ($block -notmatch $BlockPattern) { Add-Err $tab $n "「鉱石ブロック」($block) はバニラのブロックのid(例: deepslate_copper_ore)にしてください" }
  else {
    $bid = $block -replace '^minecraft:', ''
    if ($bid -eq 'red_shulker_box') { Add-Err $tab $n '「鉱石ブロック」に red_shulker_box は使えません(アイテムを渡す仕組みで使っているため)' }
    elseif ($MachineBlocks -contains $bid) { Add-Err $tab $n "「鉱石ブロック」に $bid は使えません(機械の核・搬入口・搬出口・筐体に使っているため)" }
    elseif ($blockOwner.ContainsKey($bid)) { Add-Err $tab $n "鉱石ブロック「$bid」は鉱脈「$($blockOwner[$bid])」でも使われています(1つのブロックは1つの鉱脈だけ)" }
    else { $blockOwner[$bid] = $id }
  }
  if (-not $ores.Contains($ore)) { Add-Err $tab $n "原石「$ore」が「アイテム」タブに種類「原石」としてありません" }
  [void](Check-Int $tab $n '必要ランク' $rank 1)

  # レア度の重み: 「レア度=重み; …」(レア度は1〜5)
  $weights = New-Object System.Collections.Generic.List[string]
  $total = 0
  $wp = Parse-Pairs $tab $n 'レア度の重み' (Cell $r 'レア度の重み') ';'
  foreach ($k in $wp.Keys) {
    if ($k -notmatch '^[1-5]$') { Add-Err $tab $n "「レア度の重み」のレア度 $k は1〜5にしてください"; continue }
    if (-not (Check-Int $tab $n "レア度 $k の重み" $wp[$k] 0)) { continue }
    $weights.Add("{rare:$k,weight:$($wp[$k])}"); $total += [int]$wp[$k]
  }
  if ($total -lt 1) { Add-Err $tab $n '「レア度の重み」の合計を1以上にしてください(例: 1=60; 2=25; 3=10; 4=4; 5=1)' }

  if ($Errors.Count -gt $errBefore) { continue }
  # 鉱石ブロックのルートテーブル(data/minecraft/loot_table/blocks/<ブロック>.json)。抽選はせず、目印を1個だけ落とす。
  # 目印は custom_data に鉱脈のidを持ち、元のアイテム・見た目・名前は原石と同じ。持ち物に入ると test:mine/token/convert が原石に変える
  $o = $ores[$ore]
  $blockLoot["loot_table\blocks\$bid.json"] = @"
{
  "type": "minecraft:block",
  "pools": [
    {
      "rolls": 1,
      "entries": [
        {
          "type": "minecraft:item",
          "name": "$CommonBaseItem",
          "modifier": [
            {
              "type": "minecraft:set_components",
              "components": {
                "minecraft:custom_data": {"test": {"ore_token": "$id"}},
                "minecraft:item_model": "$($o.model)",
                "minecraft:custom_name": {"text": $(Json-Str $o.name), "italic": false}
              }
            }
          ]
        }
      ]
    }
  ]
}
"@ -replace "`r", ''
  $veins[$id] = @{ row = $n; block = $bid; rank = [int]$rank }
  $veinDecls.Add("data modify storage test: asset.vein.$id set value {block:`"minecraft:$bid`",ore:`"$ore`",rank:$rank,weights:[$($weights -join ',')],weight_total:$total,structure:`"$struct`"}")
  $veinDecls.Add("data modify storage test: asset.vein_ids append value `"$id`"")
}

# ツルハシ: asset.pickaxe.<id> = {item, name, rank, speed, blocks}。blocks は必要ランクがこのランク以下の鉱脈の鉱石ブロック
$pickaxes = [ordered]@{}
$pickaxeDecls = New-Object System.Collections.Generic.List[string]
foreach ($r in $data.pickaxes) {
  $tab = $Tabs.pickaxes; $n = $r.__row
  $id = Cell $r 'id'
  if (-not (Check-Id $tab $n 'id' $id)) { continue }
  if ($pickaxes.Contains($id)) { Add-Err $tab $n "id「$id」が重複しています"; continue }
  $name = Cell $r '名前'; $item = Cell $r 'アイテム'; $rank = Cell $r 'ランク'; $speed = Cell $r '採掘速度'
  if ($name -eq '') { Add-Err $tab $n '「名前」が空です' }
  if ($item -notmatch $ItemPattern) { Add-Err $tab $n "「アイテム」($item) がアイテムidの形ではありません" }
  if (-not (Check-Int $tab $n 'ランク' $rank 1)) { continue }
  if ($speed -notmatch '^\d+(\.\d+)?$' -or [double]::Parse($speed, [Globalization.CultureInfo]::InvariantCulture) -le 0) { Add-Err $tab $n "「採掘速度」($speed) は0より大きい数にしてください"; continue }
  $blocks = @($veins.Values | Where-Object { $_.rank -le [int]$rank } | ForEach-Object { "`"minecraft:$($_.block)`"" })
  if ($blocks.Count -eq 0) { Add-Err $tab $n "このツルハシ(ランク $rank)で掘れる鉱脈がありません"; continue }
  $pickaxes[$id] = @{ rank = [int]$rank }
  $pickaxeDecls.Add("data modify storage test: asset.pickaxe.$id set value {item:`"$item`",name:`"$(Esc $name)`",rank:$rank,speed:$($speed)f,blocks:[$($blocks -join ',')]}")
  $pickaxeDecls.Add("data modify storage test: asset.pickaxe_ids append value `"$id`"")
}
# どのツルハシでも掘れない鉱脈は警告(生成は止めない)
$maxRank = 0; foreach ($p in $pickaxes.Values) { if ($p.rank -gt $maxRank) { $maxRank = $p.rank } }
foreach ($vid in $veins.Keys) {
  if ($veins[$vid].rank -gt $maxRank) { Add-Warn $Tabs.veins $veins[$vid].row "鉱脈「$vid」(必要ランク $($veins[$vid].rank))は、どのツルハシでも掘れません" }
}

# ---------------------------------------------------------------- 精錬(機械で原石を加工した結果)と燃料

# 前処理の機械のid: 手書きのレジストリ init/asset/machine の asset.machine.<id> のうち kind:"pre" のもの
$PreMachines = @()
$machineBody = (Read-Fn 'init\asset\machine.mcfunction') -replace '\\\r?\n\s*', ''
foreach ($m in [regex]::Matches($machineBody, '(?m)^data modify storage test: asset\.machine\.([a-z0-9_]+) set value \{.*kind:"pre"')) { $PreMachines += $m.Groups[1].Value }

# 精錬の主産物: asset.refine.<原石>.main = [{material, weight, weight_rare, count, count_stage}]。
#   重み = weight + weight_rare × (レア度 − 1)、個数 = count + count_stage × 段階
# 精錬の副産物: asset.refine.<原石>.by = [{material, chance, chance_rare, chance_stage, count}]。
#   確率(%) = chance + chance_rare × (レア度 − 1) + chance_stage × 段階(100で頭打ち)
$refineMain = [ordered]@{}; $refineBy = [ordered]@{}; $refineBaseWeight = @{}
foreach ($o in $ores.Keys) { $refineMain[$o] = New-Object System.Collections.Generic.List[string]; $refineBy[$o] = New-Object System.Collections.Generic.List[string]; $refineBaseWeight[$o] = 0 }
foreach ($r in $data.refine_main) {
  $tab = $Tabs.refine_main; $n = $r.__row
  $ore = Cell $r '原石'; $mat = Cell $r '素材'
  $w = Cell $r '重み'; $wr = Cell $r 'レア度ごとの重み'; $c = Cell $r '個数'; $cs = Cell $r '段階ごとの個数'
  if ($wr -eq '') { $wr = '0' }; if ($cs -eq '') { $cs = '0' }
  $ok = $true
  if (-not $ores.Contains($ore)) { Add-Err $tab $n "原石「$ore」が「アイテム」タブに種類「原石」としてありません"; $ok = $false }
  if (-not $materials.Contains($mat)) { Add-Err $tab $n "素材「$mat」が「アイテム」タブにありません"; $ok = $false }
  if (-not (Check-Int $tab $n '重み' $w 0)) { $ok = $false }
  if (-not (Check-Int $tab $n 'レア度ごとの重み' $wr 0)) { $ok = $false }
  if (-not (Check-Int $tab $n '個数' $c 1)) { $ok = $false }
  if (-not (Check-Int $tab $n '段階ごとの個数' $cs 0)) { $ok = $false }
  if (-not $ok) { continue }
  $refineMain[$ore].Add("{material:`"$mat`",weight:$w,weight_rare:$wr,count:$c,count_stage:$cs}")
  $refineBaseWeight[$ore] += [int]$w
}
foreach ($o in $ores.Keys) {
  if ($refineMain[$o].Count -eq 0) { Add-Err $Tabs.refine_main 0 "原石「$o」の行がありません(精錬炉に入れても何も出なくなるため、1行以上書いてください)" }
  elseif ($refineBaseWeight[$o] -lt 1) { Add-Err $Tabs.refine_main 0 "原石「$o」の「重み」の合計を1以上にしてください(レア度1のときに、何も選べなくなるため)" }
}
foreach ($r in $data.refine_by) {
  $tab = $Tabs.refine_by; $n = $r.__row
  $ore = Cell $r '原石'; $mat = Cell $r '素材'
  $ch = Cell $r '確率'; $chr = Cell $r 'レア度ごとの確率'; $chs = Cell $r '段階ごとの確率'; $c = Cell $r '個数'
  if ($chr -eq '') { $chr = '0' }; if ($chs -eq '') { $chs = '0' }
  $ok = $true
  if (-not $ores.Contains($ore)) { Add-Err $tab $n "原石「$ore」が「アイテム」タブに種類「原石」としてありません"; $ok = $false }
  if (-not $materials.Contains($mat)) { Add-Err $tab $n "素材「$mat」が「アイテム」タブにありません"; $ok = $false }
  if (-not (Check-Int $tab $n '確率' $ch 0)) { $ok = $false }
  if (-not (Check-Int $tab $n 'レア度ごとの確率' $chr 0)) { $ok = $false }
  if (-not (Check-Int $tab $n '段階ごとの確率' $chs 0)) { $ok = $false }
  if (-not (Check-Int $tab $n '個数' $c 1)) { $ok = $false }
  if (-not $ok) { continue }
  $refineBy[$ore].Add("{material:`"$mat`",chance:$ch,chance_rare:$chr,chance_stage:$chs,count:$c}")
}
$refineDecls = New-Object System.Collections.Generic.List[string]
foreach ($o in $ores.Keys) {
  $refineDecls.Add("data modify storage test: asset.refine.$o set value {main:[$($refineMain[$o] -join ',')],by:[$($refineBy[$o] -join ',')]}")
}

# 前処理の副産物: asset.pre_by.<機械>.<原石> = [{material, chance, chance_rare, count}]。
#   確率(%) = chance + chance_rare × (レア度 − 1)(100で頭打ち)。行の無い機械と原石の組み合わせは、副産物が出ないだけ
$preBy = [ordered]@{}
foreach ($r in $data.pre_by) {
  $tab = $Tabs.pre_by; $n = $r.__row
  $mc = Cell $r '機械'; $ore = Cell $r '原石'; $mat = Cell $r '素材'
  $ch = Cell $r '確率'; $chr = Cell $r 'レア度ごとの確率'; $c = Cell $r '個数'
  if ($chr -eq '') { $chr = '0' }
  $ok = $true
  if ($PreMachines -notcontains $mc) { Add-Err $tab $n "機械「$mc」は前処理の機械ではありません(init/asset/machine の kind:`"pre`" の機械: $($PreMachines -join ' / '))"; $ok = $false }
  if (-not $ores.Contains($ore)) { Add-Err $tab $n "原石「$ore」が「アイテム」タブに種類「原石」としてありません"; $ok = $false }
  if (-not $materials.Contains($mat)) { Add-Err $tab $n "素材「$mat」が「アイテム」タブにありません"; $ok = $false }
  if (-not (Check-Int $tab $n '確率' $ch 0)) { $ok = $false }
  if (-not (Check-Int $tab $n 'レア度ごとの確率' $chr 0)) { $ok = $false }
  if (-not (Check-Int $tab $n '個数' $c 1)) { $ok = $false }
  if (-not $ok) { continue }
  $key = "$mc.$ore"
  if (-not $preBy.Contains($key)) { $preBy[$key] = New-Object System.Collections.Generic.List[string] }
  $preBy[$key].Add("{material:`"$mat`",chance:$ch,chance_rare:$chr,count:$c}")
}
foreach ($key in $preBy.Keys) {
  $refineDecls.Add("data modify storage test: asset.pre_by.$key set value [$($preBy[$key] -join ',')]")
}

# 燃料: asset.fuel."<アイテムid>" = {count}(1個で何回処理できるか)。アイテムのidだけで判定する
$fuels = @{}
$fuelDecls = New-Object System.Collections.Generic.List[string]
foreach ($r in $data.fuels) {
  $tab = $Tabs.fuels; $n = $r.__row
  $item = Cell $r 'アイテム'; $c = Cell $r '回数'
  if ($item -notmatch $ItemPattern) { Add-Err $tab $n "「アイテム」($item) がアイテムidの形ではありません"; continue }
  $fid = if ($item -match ':') { $item } else { "minecraft:$item" }
  if ($fuels.ContainsKey($fid)) { Add-Err $tab $n "アイテム「$fid」が重複しています"; continue }
  if (-not (Check-Int $tab $n '回数' $c 1)) { continue }
  $fuels[$fid] = $true
  $fuelDecls.Add("data modify storage test: asset.fuel.`"$fid`" set value {count:$c}")
}
if ($fuels.Count -eq 0) { Add-Warn $Tabs.fuels 0 '燃料が1つもありません(機械が動かなくなります)' }

# ---------------------------------------------------------------- 採取(採取ポイント・採取の道具)

# 採取の道具: asset.gather_tool.<id> = {item, model, name, kind, rank}。元のアイテムは素材と同じ $CommonBaseItem
$gatherTools = [ordered]@{}
$gatherToolKinds = @{}
$gatherDecls = New-Object System.Collections.Generic.List[string]
foreach ($r in $data.gather_tools) {
  $tab = $Tabs.gather_tools; $n = $r.__row
  $id = Cell $r 'id'
  if (-not (Check-Id $tab $n 'id' $id)) { continue }
  if ($gatherTools.Contains($id)) { Add-Err $tab $n "id「$id」が重複しています"; continue }
  $name = Cell $r '名前'; $look = Cell $r '見た目'; $kind = Cell $r '種類'; $rank = Cell $r 'ランク'
  if ($name -eq '') { Add-Err $tab $n '「名前」が空です' }
  if ($look -notmatch $ItemPattern) { Add-Err $tab $n "「見た目」($look) がアイテムidの形ではありません"; continue }
  if (-not (Check-Id $tab $n '種類' $kind)) { continue }
  if (-not (Check-Int $tab $n 'ランク' $rank 1)) { continue }
  $model = if ($look -match ':') { $look } else { "minecraft:$look" }
  $gatherTools[$id] = $true; $gatherToolKinds[$kind] = $true
  $gatherDecls.Add("data modify storage test: asset.gather_tool.$id set value {item:`"$CommonBaseItem`",model:`"$model`",name:`"$(Esc $name)`",kind:`"$kind`",rank:$rank}")
  $gatherDecls.Add("data modify storage test: asset.gather_tool_ids append value `"$id`"")
}

# 採取の中身: 採取物ごとの行 [{material, rank, chance, chance_rank, min, max}]
$gatherDrops = @{}
foreach ($r in $data.gather_drops) {
  $tab = $Tabs.gather_drops; $n = $r.__row
  $g = Cell $r '採取物'; $mat = Cell $r '素材'
  $rk = Cell $r '必要ランク'; $ch = Cell $r '確率'; $chr = Cell $r 'ランクごとの確率'; $mn = Cell $r '最小'; $mx = Cell $r '最大'
  if ($rk -eq '') { $rk = '0' }; if ($chr -eq '') { $chr = '0' }
  $ok = $true
  if (-not $materials.Contains($mat)) { Add-Err $tab $n "素材「$mat」が「アイテム」タブにありません"; $ok = $false }
  foreach ($p in @(@('必要ランク', $rk, 0), @('確率', $ch, 0), @('ランクごとの確率', $chr, 0), @('最小', $mn, 1), @('最大', $mx, 1))) { if (-not (Check-Int $tab $n $p[0] $p[1] $p[2])) { $ok = $false } }
  if ($ok -and [int]$mx -lt [int]$mn) { Add-Err $tab $n "「最大」($mx) は「最小」($mn) 以上にしてください"; $ok = $false }
  if ($ok -and -not (Check-MaxDrop $tab $n $mx)) { $ok = $false }
  if (-not $ok) { continue }
  if (-not $gatherDrops.ContainsKey($g)) { $gatherDrops[$g] = New-Object System.Collections.Generic.List[string] }
  $gatherDrops[$g].Add("{material:`"$mat`",rank:$rk,chance:$ch,chance_rank:$chr,min:$mn,max:$mx}")
}

# 採取物: asset.gather.<id> = {name, block, after, tool, respawn, drops}。after が "" なら、採った後は見た目を消す(air)
$gathers = [ordered]@{}
foreach ($r in $data.gathers) {
  $tab = $Tabs.gathers; $n = $r.__row
  $id = Cell $r 'id'
  if (-not (Check-Id $tab $n 'id' $id)) { continue }
  if ($gathers.Contains($id)) { Add-Err $tab $n "id「$id」が重複しています"; continue }
  $name = Cell $r '名前'; $block = Cell $r '見た目'; $after = Cell $r '採った後の見た目'; $tool = Cell $r '道具'; $resp = Cell $r '復活時間'
  $ok = $true
  if ($name -eq '') { Add-Err $tab $n '「名前」が空です'; $ok = $false }
  if ($block -notmatch $BlockPattern) { Add-Err $tab $n "「見た目」($block) はバニラのブロックのid(例: fern)にしてください"; $ok = $false }
  if ($after -ne '' -and $after -notmatch $BlockPattern) { Add-Err $tab $n "「採った後の見た目」($after) はバニラのブロックのidか空にしてください"; $ok = $false }
  if (-not (Check-Id $tab $n '道具' $tool)) { $ok = $false }
  if (-not (Check-Int $tab $n '復活時間' $resp 0)) { $ok = $false }
  if (-not $ok) { continue }
  if (-not $gatherToolKinds.ContainsKey($tool)) { Add-Warn $tab $n "道具の種類「$tool」の道具が「道具」タブにありません(素手でだけ採ることになります)" }
  $b = 'minecraft:' + ($block -replace '^minecraft:', ''); $a = if ($after -eq '') { 'minecraft:air' } else { 'minecraft:' + ($after -replace '^minecraft:', '') }
  $drops = if ($gatherDrops.ContainsKey($id)) { $gatherDrops[$id] -join ',' } else { '' }
  if ($drops -eq '') { Add-Warn $tab $n "採取物「$id」の行が「ドロップ」タブに種類「採取」としてありません(何も採れません)" }
  $gathers[$id] = @{ block = $b }
  $gatherDecls.Add("data modify storage test: asset.gather.$id set value {name:`"$(Esc $name)`",block:`"$b`",after:`"$a`",tool:`"$tool`",respawn:$resp,drops:[$drops]}")
  $gatherDecls.Add("data modify storage test: asset.gather_ids append value `"$id`"")
}
foreach ($g in $gatherDrops.Keys) { if (-not $gathers.Contains($g)) { Add-Err $Tabs.gather_drops 0 "採取物「$g」が「採取物」タブにありません" } }


# ---------------------------------------------------------------- 釣り(釣り場・釣りの中身)

# 釣りの中身: asset.fish_pool.<id> = {entries:[{material, weight, min, max}], total}。default は、どの釣り場にも当てはまらないとき
$fishPools = [ordered]@{}
foreach ($r in $data.fishing_pools) {
  $tab = $Tabs.fishing_pools; $n = $r.__row
  $p = Cell $r '中身'; $mat = Cell $r '素材'; $w = Cell $r '重み'; $mn = Cell $r '最小'; $mx = Cell $r '最大'
  if (-not (Check-Id $tab $n '中身' $p)) { continue }
  $ok = $true
  if (-not $materials.Contains($mat)) { Add-Err $tab $n "素材「$mat」が「アイテム」タブにありません"; $ok = $false }
  foreach ($q in @(@('重み', $w, 0), @('最小', $mn, 1), @('最大', $mx, 1))) { if (-not (Check-Int $tab $n $q[0] $q[1] $q[2])) { $ok = $false } }
  if ($ok -and [int]$mx -lt [int]$mn) { Add-Err $tab $n "「最大」($mx) は「最小」($mn) 以上にしてください"; $ok = $false }
  if ($ok -and -not (Check-MaxDrop $tab $n $mx)) { $ok = $false }
  if (-not $ok) { continue }
  if (-not $fishPools.Contains($p)) { $fishPools[$p] = @{ entries = (New-Object System.Collections.Generic.List[string]); total = 0 } }
  $fishPools[$p].entries.Add("{material:`"$mat`",weight:$w,min:$mn,max:$mx}"); $fishPools[$p].total += [int]$w
}
if (-not $fishPools.Contains('default')) { Add-Err $Tabs.fishing_pools 0 '中身「default」の行がありません(どの釣り場にも当てはまらないときに使います)' }
foreach ($p in $fishPools.Keys) { if ($fishPools[$p].total -lt 1) { Add-Err $Tabs.fishing_pools 0 "中身「$p」の「重み」の合計を1以上にしてください" } }

# 釣り場: 上の行ほど優先。浮きの位置が範囲の中で、天気・時間帯が当てはまる最初の行の中身の目印が釣れる。
# 目印は鉱石の目印と同じく、ルートテーブルは条件だけで1つに決め(抽選しない)、中身は持ち物に入ったときに test:fish/token/convert が rng/roll で決める
$FishToken = @{ model = 'minecraft:cod'; name = '釣った魚' }
$WeatherConds = @{ any = $null; clear = '{"type": "minecraft:weather_check", "raining": false}'; rain = '{"type": "minecraft:weather_check", "raining": true}'; thunder = '{"type": "minecraft:weather_check", "thundering": true}' }
# 時間帯: 1日 = 24000 tick の周期(昼 0〜11999、夜 12000〜23999)。26.3 の time_check はワールドの時計(clock)を持つので、overworld の時計を使う
$TimeConds = @{ any = $null; day = '{"type": "minecraft:time_check", "clock": "minecraft:overworld", "period": 24000, "value": {"min": 0, "max": 11999}}'; night = '{"type": "minecraft:time_check", "clock": "minecraft:overworld", "period": 24000, "value": {"min": 12000, "max": 23999}}' }
function Fish-Entry([string]$pool, [string]$cond) {
  $c = if ($cond) { "`n              `"condition`": $cond," } else { '' }
  return @"
            {
              "type": "minecraft:item",
              "name": "$CommonBaseItem",$c
              "modifier": [
                {
                  "type": "minecraft:set_components",
                  "components": {
                    "minecraft:custom_data": {"test": {"fish_token": "$pool"}},
                    "minecraft:item_model": "$($FishToken.model)",
                    "minecraft:custom_name": {"text": $(Json-Str $FishToken.name), "italic": false}
                  }
                }
              ]
            }
"@
}
$fishSpotIds = @{}
$fishEntries = New-Object System.Collections.Generic.List[string]
$fishSpotDecls = New-Object System.Collections.Generic.List[string]
foreach ($r in $data.fishing_spots) {
  $tab = $Tabs.fishing_spots; $n = $r.__row
  $id = Cell $r 'id'
  if (-not (Check-Id $tab $n 'id' $id)) { continue }
  if ($fishSpotIds.ContainsKey($id)) { Add-Err $tab $n "id「$id」が重複しています"; continue }
  $weather = Cell $r '天気'; $time = Cell $r '時間帯'; $pool = Cell $r '中身'
  if ($weather -eq '') { $weather = 'any' }; if ($time -eq '') { $time = 'any' }
  $ok = $true
  if (-not $WeatherConds.ContainsKey($weather)) { Add-Err $tab $n "「天気」($weather) は any / clear / rain / thunder のどれかにしてください"; $ok = $false }
  if (-not $TimeConds.ContainsKey($time)) { Add-Err $tab $n "「時間帯」($time) は any / day / night のどれかにしてください"; $ok = $false }
  if (-not $fishPools.Contains($pool)) { Add-Err $tab $n "中身「$pool」が「ドロップ」タブに種類「釣り」としてありません"; $ok = $false }
  $area = Parse-Ints $tab $n '範囲' (Cell $r '範囲') 6 '100 50 200 160 70 260'
  if (-not $ok -or $null -eq $area) { continue }
  $fishSpotIds[$id] = $true
  $x1 = [Math]::Min($area[0], $area[3]); $y1 = [Math]::Min($area[1], $area[4]); $z1 = [Math]::Min($area[2], $area[5])
  $x2 = [Math]::Max($area[0], $area[3]); $y2 = [Math]::Max($area[1], $area[4]); $z2 = [Math]::Max($area[2], $area[5])
  # 範囲はブロックの座標なので、浮きの位置(小数)で見るときは上の端を +1 する
  $conds = @("{`"type`": `"minecraft:location_check`", `"predicate`": {`"position`": {`"x`": {`"min`": $x1, `"max`": $($x2 + 1)}, `"y`": {`"min`": $y1, `"max`": $($y2 + 1)}, `"z`": {`"min`": $z1, `"max`": $($z2 + 1)}}}}")
  if ($WeatherConds[$weather]) { $conds += $WeatherConds[$weather] }
  if ($TimeConds[$time]) { $conds += $TimeConds[$time] }
  $cond = if ($conds.Count -eq 1) { $conds[0] } else { "{`"type`": `"minecraft:all_of`", `"terms`": [$($conds -join ', ')]}" }
  $fishEntries.Add((Fish-Entry $pool $cond))
  $fishSpotDecls.Add("data modify storage test: asset.fishing_spots append value {id:`"$id`",pool:`"$pool`",weather:`"$weather`",time:`"$time`",x1:$x1,y1:$y1,z1:$z1,dx:$($x2 - $x1),dy:$($y2 - $y1),dz:$($z2 - $z1)}")
}
$fishEntries.Add((Fish-Entry 'default' ''))
# バニラの釣りのルートテーブルを上書きする(バニラの魚・ゴミ・お宝は出なくなり、宝釣りも効かなくなる。入れ食いはバニラのまま)
$blockLoot['loot_table\gameplay\fishing.json'] = @"
{
  "type": "minecraft:fishing",
  "pools": [
    {
      "rolls": 1,
      "entries": [
        {
          "type": "minecraft:alternatives",
          "children": [
$($fishEntries -join ",`n")
          ]
        }
      ]
    }
  ]
}
"@ -replace "`r", ''
$fishDecls = New-Object System.Collections.Generic.List[string]
foreach ($p in $fishPools.Keys) {
  $fishDecls.Add("data modify storage test: asset.fish_pool.$p set value {entries:[$($fishPools[$p].entries -join ',')],total:$($fishPools[$p].total)}")
  $fishDecls.Add("data modify storage test: asset.fish_pool_ids append value `"$p`"")
}
$fishDecls.Add("data modify storage test: asset.fish_token_item set value {item:`"$CommonBaseItem`",model:`"$($FishToken.model)`",name:`"$(Esc $FishToken.name)`"}")
$fishDecls.AddRange($fishSpotDecls)

# ---------------------------------------------------------------- 普通の作物のドロップ

# 対象の作物(バニラの作物ブロック): 育ちきった age、育ちきる前に落ちるもの(バニラでも乱数を使わず1個)、目印の見た目。
# 26.3 の jar の data/minecraft/loot_table/blocks/<作物>.json で確かめた
$Crops = [ordered]@{
  wheat     = @{ age = 7; young = 'minecraft:wheat_seeds';    model = 'minecraft:wheat' }
  carrots   = @{ age = 7; young = 'minecraft:carrot';         model = 'minecraft:carrot' }
  potatoes  = @{ age = 7; young = 'minecraft:potato';         model = 'minecraft:potato' }
  beetroots = @{ age = 3; young = 'minecraft:beetroot_seeds'; model = 'minecraft:beetroot' }
}
# 作物のドロップ: asset.crop.<作物> = {drops:[{item, min, max}]}。育ちきった作物を壊すと目印(custom_data.test.crop_token)が1個落ち、
# 持ち物に入ったときに test:crop/token/convert が行ごとに個数を rng/roll で決めて、普通のバニラのアイテムを渡す
$cropDrops = [ordered]@{}
foreach ($r in $data.crop_drops) {
  $tab = $Tabs.crop_drops; $n = $r.__row
  $c = Cell $r '作物'; $item = Cell $r 'アイテム'; $mn = Cell $r '最小'; $mx = Cell $r '最大'
  $ok = $true
  if (-not $Crops.Contains($c)) { Add-Err $tab $n "作物「$c」は対象ではありません(使えるもの: $(@($Crops.Keys) -join ' / '))"; $ok = $false }
  if ($item -notmatch $ItemPattern) { Add-Err $tab $n "「アイテム」($item) がアイテムidの形ではありません"; $ok = $false }
  if (-not (Check-Int $tab $n '最小' $mn 0)) { $ok = $false }
  if (-not (Check-Int $tab $n '最大' $mx 0)) { $ok = $false }
  if ($ok -and [int]$mx -lt [int]$mn) { Add-Err $tab $n "「最大」($mx) は「最小」($mn) 以上にしてください"; $ok = $false }
  if ($ok -and -not (Check-MaxDrop $tab $n $mx)) { $ok = $false }
  if (-not $ok) { continue }
  $iid = if ($item -match ':') { $item } else { "minecraft:$item" }
  if (-not $cropDrops.Contains($c)) { $cropDrops[$c] = New-Object System.Collections.Generic.List[string] }
  $cropDrops[$c].Add("{item:`"$iid`",min:$mn,max:$mx}")
}
$cropDecls = New-Object System.Collections.Generic.List[string]
foreach ($c in $cropDrops.Keys) {
  $cropDecls.Add("data modify storage test: asset.crop.$c set value {drops:[$($cropDrops[$c] -join ',')]}")
  $cropDecls.Add("data modify storage test: asset.crop_ids append value `"$c`"")
  # 行のある作物だけ、バニラのルートテーブルを上書きする(抽選しない。育ちきる前は決まった1個、育ちきったら目印1個)
  $cd = $Crops[$c]
  $blockLoot["loot_table\blocks\$c.json"] = @"
{
  "type": "minecraft:block",
  "pools": [
    {
      "rolls": 1,
      "entries": [
        {
          "type": "minecraft:alternatives",
          "children": [
            {
              "type": "minecraft:item",
              "name": "$CommonBaseItem",
              "condition": {"type": "minecraft:match_block", "blocks": "minecraft:$c", "state": {"age": "$($cd.age)"}},
              "modifier": [
                {
                  "type": "minecraft:set_components",
                  "components": {
                    "minecraft:custom_data": {"test": {"crop_token": "$c"}},
                    "minecraft:item_model": "$($cd.model)",
                    "minecraft:custom_name": {"text": "収穫物", "italic": false}
                  }
                }
              ]
            },
            {
              "type": "minecraft:item",
              "name": "$($cd.young)"
            }
          ]
        }
      ]
    }
  ]
}
"@ -replace "`r", ''
}

# ---------------------------------------------------------------- 魔法作物

# 見た目に借りられるバニラの作物ブロックと、その age の数(0〜数−1)
$CropAges = @{ wheat = 8; carrots = 8; potatoes = 8; beetroots = 4; nether_wart = 4; sweet_berry_bush = 4; torchflower_crop = 2; pitcher_crop = 5; cocoa = 3; melon_stem = 8; pumpkin_stem = 8 }
# 魔法作物: asset.magic_crop.<id> = {name, seed_item, seed_model, block, ages, last, step, essence, min, max, seed_chance}。
#   ages[段階] = その段階の見た目の age(段階 last = 段階数−1 が育ちきり)。step = 1段階にかかる tick(成長時間 × 20 ÷ (段階数−1))
$magicCropDecls = New-Object System.Collections.Generic.List[string]
$magicCrops = @{}
foreach ($r in $data.magic_crops) {
  $tab = $Tabs.magic_crops; $n = $r.__row
  $id = Cell $r 'id'
  if (-not (Check-Id $tab $n 'id' $id)) { continue }
  if ($magicCrops.ContainsKey($id)) { Add-Err $tab $n "id「$id」が重複しています"; continue }
  $name = Cell $r '名前'; $seed = Cell $r '種の見た目'; $block = (Cell $r '作物の見た目') -replace '^minecraft:', ''
  $st = Cell $r '段階数'; $time = Cell $r '成長時間'; $ess = Cell $r 'エッセンス'; $mn = Cell $r '最小'; $mx = Cell $r '最大'; $sc = Cell $r '種が増える確率'
  $ok = $true
  if ($name -eq '') { Add-Err $tab $n '「名前」が空です'; $ok = $false }
  if ($seed -notmatch $ItemPattern) { Add-Err $tab $n "「種の見た目」($seed) がアイテムidの形ではありません"; $ok = $false }
  if (-not $CropAges.ContainsKey($block)) { Add-Err $tab $n "「作物の見た目」($block) は age を持つバニラの作物ブロック($(@($CropAges.Keys | Sort-Object) -join ' / '))にしてください"; $ok = $false }
  if (-not $materials.Contains($ess) -or $materials[$ess].role -ne 'essence') { Add-Err $tab $n "エッセンス「$ess」が「アイテム」タブに種類「エッセンス」としてありません"; $ok = $false }
  foreach ($q in @(@('段階数', $st, 1), @('成長時間', $time, 1), @('最小', $mn, 1), @('最大', $mx, 1), @('種が増える確率', $sc, 0))) { if (-not (Check-Int $tab $n $q[0] $q[1] $q[2])) { $ok = $false } }
  if ($ok -and [int]$sc -gt 100) { Add-Err $tab $n "「種が増える確率」($sc) は0〜100にしてください"; $ok = $false }
  if ($ok -and [int]$mx -lt [int]$mn) { Add-Err $tab $n "「最大」($mx) は「最小」($mn) 以上にしてください"; $ok = $false }
  if ($ok -and -not (Check-MaxDrop $tab $n $mx)) { $ok = $false }
  if ($ok -and [int]$st -gt $CropAges[$block]) { Add-Err $tab $n "「段階数」($st) は $block の age の数($($CropAges[$block]))以下にしてください"; $ok = $false }
  if (-not $ok) { continue }
  $magicCrops[$id] = $true
  $last = [int]$st - 1; $maxAge = $CropAges[$block] - 1
  $ages = if ($last -eq 0) { @($maxAge) } else { @(0..$last | ForEach-Object { [int][Math]::Round($_ * $maxAge / $last) }) }
  $step = if ($last -eq 0) { 0 } else { [int][Math]::Ceiling([int]$time * 20 / $last) }
  $seedModel = if ($seed -match ':') { $seed } else { "minecraft:$seed" }
  $magicCropDecls.Add("data modify storage test: asset.magic_crop.$id set value {name:`"$(Esc $name)`",seed_item:`"$CommonBaseItem`",seed_model:`"$seedModel`",block:`"minecraft:$block`",ages:[$($ages -join ',')],last:$last,step:$step,essence:`"$ess`",min:$mn,max:$mx,seed_chance:$sc}")
  $magicCropDecls.Add("data modify storage test: asset.magic_crop_ids append value `"$id`"")
}

# ---------------------------------------------------------------- レシピ(カスタムクラフター)

# 出るものの種類 => その種類の id があるか / clear の条件(取り返すとき)
$MachineIds = @([regex]::Matches($machineBody, '(?m)^data modify storage test: asset\.machine\.([a-z0-9_]+) set value') | ForEach-Object { $_.Groups[1].Value })
$MachineItemIds = @([regex]::Matches($machineBody, '(?m)^data modify storage test: asset\.machine_item\.([a-z0-9_]+) set value') | ForEach-Object { $_.Groups[1].Value })
$MachinePartIds = @($MachineItemIds | Where-Object { $_ -ne 'wrench' }) + @($casings.Keys | ForEach-Object { "casing_$_" })
$StationIds = @([regex]::Matches((Read-Fn 'init\asset\station.mcfunction'), '(?m)^data modify storage test: asset\.station\.([a-z0-9_]+) set value') | ForEach-Object { $_.Groups[1].Value })
function Recipe-Out([string]$kind, [string]$id) {
  # 戻り値: clear の条件(id が無ければ $null)
  switch ($kind) {
    'material'     { if ($materials.Contains($id) -and $materials[$id].role -eq 'pattern') { return "*[minecraft:custom_data~{test:{pattern:{part:`"$($materials[$id].part)`"}}}]" }; if ($materials.Contains($id)) { $k = if ($materials[$id].role -eq 'essence') { 'essence' } else { 'material' }; return "*[minecraft:custom_data~{test:{$($k):{kind:`"$id`"}}}]" } }
    'pickaxe'      { if ($pickaxes.Contains($id)) { return "*[minecraft:custom_data~{test:{pickaxe:{id:`"$id`"}}}]" } }
    'gather_tool'  { if ($gatherTools.Contains($id)) { return "*[minecraft:custom_data~{test:{gather_tool:{id:`"$id`"}}}]" } }
    'magic_seed'   { if ($magicCrops.ContainsKey($id)) { return "*[minecraft:custom_data~{test:{magic_seed:`"$id`"}}]" } }
    'rune'         { if ($runeIds.ContainsKey($id)) { return "*[minecraft:custom_data~{test:{rune:`"$id`"}}]" } }
    'consumable'   { if ($consumableIds.ContainsKey($id)) { return "*[minecraft:custom_data~{test:{consumable:`"$id`"}}]" } }
    'machine_part' { if ($MachinePartIds -contains $id) { return "*[minecraft:custom_data~{test:{machine_item:`"$id`"}}]" } }
    'wrench'       { if ($id -eq 'wrench') { return "*[minecraft:custom_data~{test:{machine_item:`"wrench`"}}]" } }
    'machine_egg'  { if ($MachineIds -contains $id) { return "*[minecraft:custom_data~{test:{egg:`"machine:$id`"}}]" } }
    'station_egg'  { if ($StationIds -contains $id) { return "*[minecraft:custom_data~{test:{egg:`"station:$id`"}}]" } }
    'factory_key'  { return '*[minecraft:custom_data~{test:{factory_key:1b}}]' }
    'scanner'      { return '*[minecraft:custom_data~{test:{scanner:1b}}]' }
    'vanilla'      { if ($id -match $ItemPattern) { return "minecraft:$($id -replace '^minecraft:', '')" } }
  }
  return $null
}
$RecipeOutKinds = @('material', 'pickaxe', 'gather_tool', 'magic_seed', 'rune', 'consumable', 'machine_part', 'wrench', 'machine_egg', 'station_egg', 'factory_key', 'scanner', 'vanilla')
# 出るものの id を省ける種類(id は決まっている)
$RecipeFixedId = @{ wrench = 'wrench'; factory_key = 'factory_key'; scanner = 'scanner' }

# レシピ: 形(3行、各3文字。空白か . が空き)と、文字ごとの材料・数。ゲーム側は材料の9マスをそのままキーにして索引を引くので、
# ここで形を3×3の中の置ける位置すべてに置いたキーを作る(1マスは m:<素材> / o:<原石> / v:minecraft:<id> / 空。9マスを , でつなぐ)
$recipes = [ordered]@{}
$recipeIndex = [ordered]@{}   # キー => @{ recipe; need }
foreach ($r in $data.recipes) {
  $tab = $Tabs.recipes; $n = $r.__row
  $id = Cell $r 'id'
  if (-not (Check-Id $tab $n 'id' $id)) { continue }
  if ($recipes.Contains($id)) { Add-Err $tab $n "id「$id」が重複しています"; continue }
  $name = Cell $r '名前'; $shapeRaw = "$($r.'形')"; $matText = Cell $r '材料'; $outText = Cell $r '出るもの'; $count = Cell $r '個数'
  $ok = $true
  if ($name -eq '') { Add-Err $tab $n '「名前」が空です'; $ok = $false }
  if (-not (Check-Int $tab $n '個数' $count 1)) { $ok = $false } elseif ([int]$count -gt 64) { Add-Err $tab $n "「個数」($count) は1〜64にしてください"; $ok = $false }
  # 材料
  $legend = @{}
  foreach ($p in (Parse-Pairs $tab $n '材料' $matText ';').GetEnumerator()) {
    $ch = $p.Key
    if ($ch.Length -ne 1 -or $ch -eq '.' -or $ch -eq '/') { Add-Err $tab $n "「材料」の「$ch」は形に使う1文字にしてください"; $ok = $false; continue }
    if ($p.Value -notmatch '^(material|vanilla|ore):([a-z0-9_:./-]+)(\*(\d+))?$') { Add-Err $tab $n "「材料」の「$ch=$($p.Value)」は material:<素材>*数 / vanilla:<アイテム>*数 / ore:<原石>*数 の形で書いてください"; $ok = $false; continue }
    $mk = $Matches[1]; $mid = $Matches[2] -replace '^minecraft:', ''; $mn = if ($Matches[4]) { [int]$Matches[4] } else { 1 }
    if ($mn -lt 1 -or $mn -gt 64) { Add-Err $tab $n "「材料」の「$ch」の数($mn) は1〜64にしてください"; $ok = $false; continue }
    if ($mk -eq 'material' -and (-not $materials.Contains($mid) -or $materials[$mid].role -eq 'pattern')) { Add-Err $tab $n "素材「$mid」が「アイテム」タブに(型紙以外の素材として)ありません"; $ok = $false; continue }
    if ($mk -eq 'vanilla' -and $mid -notmatch $ItemPattern) { Add-Err $tab $n "「$mid」がアイテムidの形ではありません"; $ok = $false; continue }
    if ($mk -eq 'ore' -and -not $ores.Contains($mid)) { Add-Err $tab $n "原石「$mid」が「アイテム」タブに種類「原石」としてありません"; $ok = $false; continue }
    $cellKey = if ($mk -eq 'material') { "m:$mid" } elseif ($mk -eq 'ore') { "o:$mid" } else { "v:minecraft:$mid" }
    $legend[$ch] = @{ kind = $mk; id = $mid; n = $mn; key = $cellKey }
  }
  # 形
  $rows = @($shapeRaw -split '/')
  if ($rows.Count -ne 3) { Add-Err $tab $n "「形」は / で区切った3行にしてください(今は $($rows.Count) 行)"; continue }
  $grid = @()
  $used = @{}
  foreach ($row in $rows) {
    if ($row.Length -gt 3) { Add-Err $tab $n "「形」の行「$row」が3文字より長いです"; $ok = $false }
    $line = @()
    for ($j = 0; $j -lt 3; $j++) {
      $ch = if ($j -lt $row.Length) { [string]$row[$j] } else { ' ' }
      if ($ch -eq ' ' -or $ch -eq '.') { $line += '' } else { $line += $ch; $used[$ch] = $true; if (-not $legend.ContainsKey($ch)) { Add-Err $tab $n "「形」の文字「$ch」が「材料」にありません"; $ok = $false } }
    }
    $grid += , $line
  }
  foreach ($ch in $legend.Keys) { if (-not $used.ContainsKey($ch)) { Add-Err $tab $n "「材料」の「$ch」が「形」に使われていません"; $ok = $false } }
  if ($used.Count -eq 0) { Add-Err $tab $n '「形」に材料がありません'; $ok = $false }
  # 出るもの
  $ov = $outText -split ':', 2
  $ok2 = $RecipeOutKinds -contains $ov[0]
  $oid = if ($ov.Count -eq 2) { $ov[1].Trim() } elseif ($RecipeFixedId.ContainsKey($ov[0])) { $RecipeFixedId[$ov[0]] } else { '' }
  $pred = if ($ok2) { Recipe-Out $ov[0] $oid } else { $null }
  if (-not $ok2) { Add-Err $tab $n "「出るもの」($outText) の種類は $($RecipeOutKinds -join ' / ') のどれかにしてください"; $ok = $false }
  elseif ($null -eq $pred) { Add-Err $tab $n "「出るもの」($outText) の id「$oid」がありません"; $ok = $false }
  if (-not $ok) { continue }
  # 置ける位置すべてのキー
  $rs = @(0..2 | Where-Object { ($grid[$_] -join '') -ne '' }); $cs = @(0..2 | Where-Object { $c = $_; @(0..2 | Where-Object { $grid[$_][$c] -ne '' }).Count -gt 0 })
  $r0 = $rs[0]; $h = $rs[-1] - $r0 + 1; $c0 = $cs[0]; $w = $cs[-1] - $c0 + 1
  $dupe = $false
  for ($dr = 0; $dr -le 3 - $h; $dr++) { for ($dc = 0; $dc -le 3 - $w; $dc++) {
    $cells = @(); $need = @()
    for ($i = 0; $i -lt 3; $i++) { for ($j = 0; $j -lt 3; $j++) {
      $si = $i - $dr + $r0; $sj = $j - $dc + $c0
      $ch = if ($si -ge $r0 -and $si -lt $r0 + $h -and $sj -ge $c0 -and $sj -lt $c0 + $w) { $grid[$si][$sj] } else { '' }
      if ($ch -eq '') { $cells += ''; $need += 0 } else { $cells += $legend[$ch].key; $need += $legend[$ch].n }
    } }
    $key = $cells -join ','
    if ($recipeIndex.Contains($key)) { if (-not $dupe) { Add-Err $tab $n "形と材料が、レシピ「$($recipeIndex[$key].recipe)」と同じです(ずらすと同じになるものを含む。材料の数だけの違いも同じ扱い)" }; $dupe = $true; continue }
    $recipeIndex[$key] = @{ recipe = $id; need = $need }
  } }
  if ($dupe) { continue }
  # 1回分の材料(デバッグで配る用)
  $inputs = [ordered]@{}
  foreach ($row in $grid) { foreach ($ch in $row) { if ($ch -ne '') { $l = $legend[$ch]; $ik = "$($l.kind):$($l.id)"; if (-not $inputs.Contains($ik)) { $inputs[$ik] = @{ kind = $l.kind; id = $l.id; n = 0 } }; $inputs[$ik].n += $l.n } } }
  $inSnbt = @($inputs.Values | ForEach-Object { "{kind:`"$($_.kind)`",id:`"$($_.id)`",count:$($_.n)}" }) -join ','
  $shapeText = (@($grid | ForEach-Object { ($_ | ForEach-Object { if ($_ -eq '') { '.' } else { $_ } }) -join '' }) -join '/')
  $recipes[$id] = @{ snbt = "id:`"$id`",name:`"$(Esc $name)`",shape_text:`"$(Esc $shapeText)`",mat_text:`"$(Esc $matText)`",out:{kind:`"$($ov[0])`",id:`"$oid`",count:$count},pred:`"$(Esc $pred)`",inputs:[$inSnbt]" }
}

# 「<種類>:<id>*<数>」(種類はカスタムクラフターの出るものと同じ)。@{kind; id; n; pred} か $null
function Item-Spec($tab, $row, $col, [string]$text) {
  if ($text -notmatch '^([a-z_]+)(:([a-z0-9_:./-]+))?(\*(\d+))?$') { Add-Err $tab $row "「$col」の「$text」は 種類:id*数 の形で書いてください"; return $null }
  $kind = $Matches[1]; $id = if ($Matches[3]) { $Matches[3] -replace '^minecraft:', '' } elseif ($RecipeFixedId.ContainsKey($kind)) { $RecipeFixedId[$kind] } else { '' }
  $n = if ($Matches[5]) { [int]$Matches[5] } else { 1 }
  if ($RecipeOutKinds -notcontains $kind) { Add-Err $tab $row "「$col」の「$text」の種類は $($RecipeOutKinds -join ' / ') のどれかにしてください"; return $null }
  $pred = Recipe-Out $kind $id
  if ($null -eq $pred) { Add-Err $tab $row "「$col」の「$text」の id「$id」がありません"; return $null }
  if ($n -lt 1 -or $n -gt 64) { Add-Err $tab $row "「$col」の「$text」の数は1〜64にしてください"; return $null }
  return @{ kind = $kind; id = $id; n = $n; pred = $pred }
}

# ---------------------------------------------------------------- 加工(機械で素材と液体を加工する)

# 液体: 「アイテム」タブの種類「セル」の cell_<液体> の行ごとに1つ(名前は「<液体の名前>のセル」)。cell_empty は空のセル
$fluidNames = [ordered]@{}
foreach ($cid in $materials.Keys) {
  if ($materials[$cid].role -ne 'cell') { continue }
  if ($cid -eq 'cell_empty') { continue }
  if ($cid -notmatch '^cell_([a-z0-9_]+)$' -or $materials[$cid].name -notmatch '^(.+)のセル$') { Add-Err $Tabs.materials 0 "種類「セル」の「$cid」は、id を cell_<液体>、名前を「<液体>のセル」にしてください(空のセルは cell_empty)"; continue }
  $fluidNames[($cid -replace '^cell_', '')] = ($materials[$cid].name -replace 'のセル$', '')
}
if ($fluidNames.Count -gt 0 -and -not $materials.Contains('cell_empty')) { Add-Err $Tabs.materials 0 '種類「セル」の cell_empty(空のセル)の行がありません' }

# 「water*2」→ {id, n}
function Parse-Fluid($tab, $row, $col, [string]$text) {
  if ($text -notmatch '^([a-z0-9_]+)(\*(\d+))?$' -or -not $fluidNames.Contains($Matches[1])) { Add-Err $tab $row "「$col」の「$text」は 液体*数 の形で書いてください(液体は $(@($fluidNames.Keys) -join ' / '))"; return $null }
  $fid = $Matches[1]; $fn = if ($Matches[3]) { [int]$Matches[3] } else { 1 }
  if ($fn -lt 1 -or ($constCfg.Contains('machine_tank_max') -and $fn -gt [int]$constCfg.machine_tank_max)) { Add-Err $tab $row "「$col」の「$text」の数は1〜machine_tank_max(「定数」タブ)にしてください"; return $null }
  return @{ id = $fid; n = $fn }
}
# asset.process.<機械> = [{id, in:[{pred, n}], fluid:{id,n}?, time, out:[{material, count}], by:[{material, chance, chance_rare, count}], fluid_out:{id,n}?}](上の行が先)
# asset.process_in.<機械>."<素材のid か minecraft:アイテム>" = 1b(搬入口に残すもの。使う液体のセルと、液体を作る機械の空のセルを含む)
# asset.process_fluid.<機械> = {in:[{id, name, cell, pred}], out:[…]}
$processes = [ordered]@{}; $procIn = [ordered]@{}; $procFluid = [ordered]@{}; $procIds = @{}; $processRows = @()
function Add-ProcFluid([string]$mc, [string]$side, [string]$fid) {
  if (-not $procFluid.Contains($mc)) { $procFluid[$mc] = @{ in = @(); out = @() } }
  if ($procFluid[$mc][$side] -notcontains $fid) { $procFluid[$mc][$side] += $fid }
}
foreach ($m in [regex]::Matches($machineBody, '(?m)^data modify storage test: asset\.machine\.([a-z0-9_]+) set value \{.*fluid:\{id:"([a-z0-9_]+)"')) {
  if ($fluidNames.Contains($m.Groups[2].Value)) { Add-ProcFluid $m.Groups[1].Value 'in' $m.Groups[2].Value }
  else { Add-Err 'init/asset/machine' 0 "機械「$($m.Groups[1].Value)」の液体「$($m.Groups[2].Value)」のセル(cell_$($m.Groups[2].Value))が「アイテム」タブにありません" }
}
foreach ($r in $data.processes) {
  $tab = $Tabs.processes; $n = $r.__row; $errBefore = $Errors.Count
  $id = Cell $r 'id'; $mc = Cell $r '機械'; $time = Cell $r '秒数'
  if (-not (Check-Id $tab $n 'id' $id)) { continue }
  if ($procIds.ContainsKey($id)) { Add-Err $tab $n "id「$id」が重複しています"; continue }
  $procIds[$id] = $true
  if ($MachineIds -notcontains $mc) { Add-Err $tab $n "機械「$mc」がありません(init/asset/machine: $($MachineIds -join ' / '))" }
  [void](Check-Int $tab $n '秒数' $time 1)
  $in = @(); $keys = @(); $ins = @()
  foreach ($t in (Split-Ids (Cell $r '材料'))) {
    $it = Item-Spec $tab $n '材料' $t
    if ($null -eq $it) { continue }
    if (@('material', 'vanilla') -notcontains $it.kind) { Add-Err $tab $n "「材料」の「$t」の種類は material / vanilla にしてください"; continue }
    if ($it.kind -eq 'material' -and $materials[$it.id].role -eq 'cell') { Add-Err $tab $n "「材料」の「$t」はセルです(液体は「液体」に書いてください)"; continue }
    $key = if ($it.kind -eq 'vanilla') { "minecraft:$($it.id)" } else { $it.id }
    if ($keys -contains $key) { Add-Err $tab $n "「材料」に「$t」が2回あります"; continue }
    $keys += $key; $ins += $it
    $in += "{pred:`"$(Esc $it.pred)`",n:$($it.n)}"
  }
  if ($keys.Count -gt 0 -and @($keys | Where-Object { -not $fuels.ContainsKey($_) }).Count -eq 0) { Add-Err $tab $n '「材料」が燃料だけの加工は作れません(燃料はまず機械に蓄えられるため。ほかの材料と組み合わせてください)' }
  if ($in.Count -eq 0 -and $Errors.Count -eq $errBefore -and (Cell $r '液体') -eq '') { Add-Err $tab $n '「材料」か「液体」を書いてください' }
  $out = @(); $by = @(); $outs = @()
  foreach ($t in (Split-Ids (Cell $r '出るもの'))) {
    $ch = 0; $spec = $t
    if ($t -match '^(.+)@(\d+)$') { $spec = $Matches[1]; $ch = [int]$Matches[2]; if ($ch -lt 1 -or $ch -gt 100) { Add-Err $tab $n "「出るもの」の「$t」の確率は1〜100にしてください"; continue } }
    $it = Item-Spec $tab $n '出るもの' $spec
    if ($null -eq $it) { continue }
    if ($it.kind -ne 'material') { Add-Err $tab $n "「出るもの」の「$t」の種類は material にしてください"; continue }
    $outs += @{ it = $it; chance = $ch }
    if ($ch -eq 0) { $out += "{material:`"$($it.id)`",count:$($it.n)}" } else { $by += "{material:`"$($it.id)`",chance:$ch,chance_rare:0,count:$($it.n)}" }
  }
  $fi = $null; $fo = $null
  if ((Cell $r '液体') -ne '') { $fi = Parse-Fluid $tab $n '液体' (Cell $r '液体') }
  if ((Cell $r '出る液体') -ne '') { $fo = Parse-Fluid $tab $n '出る液体' (Cell $r '出る液体') }
  if ($outs.Count -eq 0 -and $null -eq $fo) { Add-Err $tab $n '「出るもの」か「出る液体」を書いてください' }
  if ($Errors.Count -gt $errBefore) { continue }
  $snbt = "id:`"$id`",in:[$($in -join ',')],time:$time,out:[$($out -join ',')],by:[$($by -join ',')]"
  if ($fi) { $snbt += ",fluid:{id:`"$($fi.id)`",n:$($fi.n)}"; Add-ProcFluid $mc 'in' $fi.id }
  if ($fo) { $snbt += ",fluid_out:{id:`"$($fo.id)`",n:$($fo.n)}"; Add-ProcFluid $mc 'out' $fo.id }
  if (-not $processes.Contains($mc)) { $processes[$mc] = @() }
  $processes[$mc] += "{$snbt}"
  if (-not $procIn.Contains($mc)) { $procIn[$mc] = @() }
  foreach ($k in $keys) { if ($procIn[$mc] -notcontains $k) { $procIn[$mc] += $k } }
  $processRows += @{ id = $id; machine = $mc; ins = $ins; outs = $outs; fluid = $fi; fluid_out = $fo }
}
$processDecls = New-Object System.Collections.Generic.List[string]
foreach ($mc in $procFluid.Keys) {
  $f = $procFluid[$mc]
  foreach ($x in $f.in) { if ($f.out -contains $x) { Add-Err $Tabs.processes 0 "機械「$mc」で、液体「$x」を使う加工と作る加工の両方があります(空のセルに詰めるか、機械に入れるかを決められないため、別の機械にしてください)" } }
  if (-not $procIn.Contains($mc)) { $procIn[$mc] = @() }
  $procIn[$mc] += @($f.in | ForEach-Object { "cell_$_" })
  if ($f.out.Count -gt 0) { $procIn[$mc] += 'cell_empty' }
  $sides = @(foreach ($side in 'in', 'out') {
    $entries = @(foreach ($x in $f[$side]) { $cp = Esc (Recipe-Out 'material' "cell_$x"); $fname = Esc $fluidNames[$x]; "{id:`"$x`",name:`"$fname`",cell:`"cell_$x`",pred:`"$cp`"}" })
    "${side}:[$($entries -join ',')]"
  })
  $processDecls.Add("data modify storage test: asset.process_fluid.$mc set value {$($sides -join ',')}")
}
foreach ($mc in $processes.Keys) { $processDecls.Add("data modify storage test: asset.process.$mc set value [$($processes[$mc] -join ',')]") }
foreach ($mc in $procIn.Keys) {
  $keyText = @($procIn[$mc] | ForEach-Object { '"' + $_ + '":1b' }) -join ','
  $processDecls.Add("data modify storage test: asset.process_in.$mc set value {$keyText}")
}

# ---------------------------------------------------------------- 分解(分解台でアイテムを相にする)

# asset.aspect_item."<キー>" = [{id, label, color, n}](1個から取れる相)。キーはカスタムクラフターの1マスと同じ
#   m:<素材> / o:<加工していない原石> / v:minecraft:<アイテム>(test:craft/custom/cell)
$breakdowns = [ordered]@{}
foreach ($r in $data.breakdowns) {
  $tab = $Tabs.breakdowns; $n = $r.__row; $t = Cell $r 'アイテム'
  if ($t -cnotmatch '^(material|ore|vanilla):([a-z0-9_]+)$') { Add-Err $tab $n "「アイテム」($t) は material:<id> / ore:<id> / vanilla:<id> の形で書いてください"; continue }
  $bk = $Matches[1]; $bid = $Matches[2]
  if ($breakdowns.Contains($t)) { Add-Err $tab $n "「$t」が重複しています"; continue }
  if ($bk -eq 'ore') { if (-not $ores.Contains($bid)) { Add-Err $tab $n "原石「$bid」が「アイテム」タブにありません"; continue } }
  elseif ($bk -eq 'material') {
    if (-not $materials.Contains($bid)) { Add-Err $tab $n "素材「$bid」が「アイテム」タブにありません"; continue }
    if (@('pattern', 'cell') -contains $materials[$bid].role) { Add-Err $tab $n "「$t」は分解できません(型紙とセルは使っても残るもの)"; continue }
  }
  $k = Parse-Aspects $tab $n '相' (Cell $r '相')
  if ($k.plain -eq '') { Add-Err $tab $n '「相」が空です'; continue }
  $breakdowns[$t] = $k.plain
  $key = switch ($bk) { 'material' { "m:$bid" } 'ore' { "o:$bid" } default { "v:minecraft:$bid" } }
  $aspectDecls.Add("data modify storage test: asset.aspect_item.`"$key`" set value $($k.snbt)")
}

# ---------------------------------------------------------------- 研究(観測・研究)

$researchDecls = New-Object System.Collections.Generic.List[string]

# 観測: asset.scan.<id> = {id, name, kind, target, aspects:[{id, label, color, n}], gain}。調べるときの照合用に、種類ごとの一覧も作る:
#   asset.scan_entity = [{id, sel}](敵・採取ポイント・エンティティの順。sel はセレクタの中身)、
#   asset.scan_block = [{id, block}]、asset.scan_item = [{id, pred}](素材・原石が先、バニラのアイテムが後。pred は if items の条件)
$ScanKinds = @('enemy', 'entity', 'block', 'item', 'gather')
$scans = [ordered]@{}
$scanTargets = @{}
$scanLists = @{ enemy = @(); gather = @(); entity = @(); block = @(); item_custom = @(); item_vanilla = @() }
foreach ($r in $data.scans) {
  $tab = $Tabs.scans; $n = $r.__row
  $id = Cell $r 'id'
  if (-not (Check-Id $tab $n 'id' $id)) { continue }
  if ($scans.Contains($id)) { Add-Err $tab $n "id「$id」が重複しています"; continue }
  $name = Cell $r '名前'; $kind = Cell $r '種類'; $target = (Cell $r '対象') -replace '^minecraft:', ''
  if ($name -eq '') { Add-Err $tab $n '「名前」が空です'; continue }
  if ($ScanKinds -notcontains $kind) { Add-Err $tab $n "「種類」($kind) は $($ScanKinds -join ' / ') のどれかにしてください"; continue }
  $list = $null; $entry = $null
  if ($kind -eq 'enemy') {
    if ($enemies.Contains($target)) { $list = 'enemy'; $entry = "{id:`"$id`",sel:`"tag=$target`"}" } else { Add-Err $tab $n "敵「$target」が「敵」タブにありません" }
  } elseif ($kind -eq 'gather') {
    if ($gathers.Contains($target)) { $list = 'gather'; $entry = "{id:`"$id`",sel:`"type=minecraft:interaction,tag=gather_point,nbt={data:{gather:{type:\`"$target\`"}}}`"}" } else { Add-Err $tab $n "採取物「$target」が「採取物」タブにありません" }
  } elseif ($target -cnotmatch $IdPattern) {
    Add-Err $tab $n "「対象」($target) がidの形ではありません"
  } elseif ($kind -eq 'entity') {
    $list = 'entity'; $entry = "{id:`"$id`",sel:`"type=minecraft:$target`"}"
  } elseif ($kind -eq 'block') {
    $list = 'block'; $entry = "{id:`"$id`",block:`"minecraft:$target`"}"
  } elseif ($materials.Contains($target) -and $materials[$target].role -ne 'pattern') {
    # アイテム: 素材のid → 原石の種類 → バニラのアイテムのid の順に見る
    $key = if ($materials[$target].role -eq 'essence') { 'essence' } else { 'material' }
    $list = 'item_custom'; $entry = "{id:`"$id`",pred:`"*[minecraft:custom_data~{test:{$($key):{kind:\`"$target\`"}}}]`"}"
  } elseif ($ores.Contains($target)) {
    $list = 'item_custom'; $entry = "{id:`"$id`",pred:`"*[minecraft:custom_data~{test:{ore:{kind:\`"$target\`"}}}]`"}"
  } else {
    $list = 'item_vanilla'; $entry = "{id:`"$id`",pred:`"minecraft:$target`"}"
  }
  if ($null -eq $list) { continue }
  $tk = "$kind $target"
  if ($scanTargets.ContainsKey($tk)) { Add-Err $tab $n "対象「$tk」は観測「$($scanTargets[$tk])」と同じです"; continue }
  $scanTargets[$tk] = $id
  $k = Parse-Aspects $tab $n '相' (Cell $r '相')
  $scans[$id] = $true
  $scanLists[$list] += $entry
  $researchDecls.Add("data modify storage test: asset.scan.$id set value {id:`"$id`",name:`"$(Esc $name)`",kind:`"$kind`",target:`"$(Esc $target)`",aspects:$($k.snbt),gain:`"$(Esc $k.gain)`"}")
  $researchDecls.Add("data modify storage test: asset.scan_ids append value `"$id`"")
}
$researchDecls.Add("data modify storage test: asset.scan_entity set value [$(@($scanLists.enemy + $scanLists.gather + $scanLists.entity) -join ',')]")
$researchDecls.Add("data modify storage test: asset.scan_block set value [$(@($scanLists.block) -join ',')]")
$researchDecls.Add("data modify storage test: asset.scan_item set value [$(@($scanLists.item_custom + $scanLists.item_vanilla) -join ',')]")

# 研究: asset.research.<id> = {id, name, icon, cost, pre:[研究id], scans:[観測id], aspects:[{id, label, color, n}], unlock:[{kind, id, path}], desc?}。
#   path は解放の記録先(oh_my_dat の test.<path>.<id>)。magic は今までの習得と同じ magic.known
$UnlockPath = [ordered]@{ magic = 'magic.known'; crop = 'unlock.crop'; machine = 'unlock.machine'; recipe = 'unlock.recipe' }
$MachineIds = @([regex]::Matches($machineBody, '(?m)^data modify storage test: asset\.machine\.([a-z0-9_]+) set value') | ForEach-Object { $_.Groups[1].Value })
$researches = [ordered]@{}
$unlockedBy = @{}
foreach ($r in $data.researches) {
  $tab = $Tabs.researches; $n = $r.__row
  $id = Cell $r 'id'
  if (-not (Check-Id $tab $n 'id' $id)) { continue }
  if ($researches.Contains($id)) { Add-Err $tab $n "id「$id」が重複しています"; continue }
  $name = Cell $r '名前'; $icon = Cell $r 'アイコン'; $cost = Cell $r 'コスト'
  if ($name -eq '') { Add-Err $tab $n '「名前」が空です' }
  if ($icon -notmatch $ItemPattern) { Add-Err $tab $n "「アイコン」($icon) がアイテムidの形ではありません" }
  if (-not (Check-Int $tab $n 'コスト' $cost 0)) { $cost = '0' }
  $pre = Split-Ids (Cell $r '前提'); $sc = Split-Ids (Cell $r '観測')
  foreach ($s in $sc) { if (-not $scans.Contains($s)) { Add-Err $tab $n "観測「$s」が「観測」タブにありません" } }
  $k = Parse-Aspects $tab $n '相' (Cell $r '相')
  $unl = @()
  foreach ($u in (Split-Ids (Cell $r '解放'))) {
    $kv = $u -split ':', 2
    if ($kv.Count -ne 2 -or -not $UnlockPath.Contains($kv[0].Trim())) { Add-Err $tab $n "「解放」の「$u」は 種類:id の形(種類は $(@($UnlockPath.Keys) -join ' / '))で書いてください"; continue }
    $uk = $kv[0].Trim(); $ui = $kv[1].Trim()
    if (-not (Check-Id $tab $n "解放($uk)" $ui)) { continue }
    if ($uk -eq 'magic' -and -not $magicReg.Contains($ui)) { Add-Err $tab $n "魔法要素「$ui」がありません(「魔法の要素」タブ)"; continue }
    if ($uk -eq 'crop' -and -not $magicCrops.ContainsKey($ui)) { Add-Err $tab $n "魔法作物「$ui」が「魔法作物」タブにありません"; continue }
    if ($uk -eq 'machine' -and $MachineIds -notcontains $ui) { Add-Err $tab $n "機械「$ui」がありません(init/asset/machine)"; continue }
    if ($uk -eq 'recipe' -and -not $recipes.Contains($ui)) { Add-Err $tab $n "レシピ「$ui」が「レシピ」タブにありません"; continue }
    $ukey = "$uk`:$ui"
    if ($unlockedBy.ContainsKey($ukey)) { Add-Warn $tab $n "「$ukey」は研究「$($unlockedBy[$ukey])」も解放しています" } else { $unlockedBy[$ukey] = $id }
    $unl += "{kind:`"$uk`",id:`"$ui`",path:`"$($UnlockPath[$uk])`"}"
  }
  $researches[$id] = @{ pre = $pre }
  $researchDecls.Add("data modify storage test: asset.research.$id set value {id:`"$id`",name:`"$(Esc $name)`",icon:`"$icon`",cost:$cost,pre:$(Snbt-Strs $pre),scans:$(Snbt-Strs $sc),aspects:$($k.snbt),unlock:[$($unl -join ',')]$(Desc-Field (Cell $r '説明'))}")
  $researchDecls.Add("data modify storage test: asset.research_ids append value `"$id`"")
}
# 職業の前提に書いた研究があるか
foreach ($jid in $jobs.Keys) { foreach ($q in $jobs[$jid].research) { if (-not $researches.Contains($q)) { Add-Err $Tabs.jobs $jobs[$jid].row "「前提」の研究「$q」が「研究」タブにありません" } } }
# 前提: あるか、循環していないか(前提が全部決まったものから順に外していき、残ったものが循環)
foreach ($id in $researches.Keys) { foreach ($p in $researches[$id].pre) { if (-not $researches.Contains($p)) { Add-Err $Tabs.researches 0 "研究「$id」の前提「$p」が「研究」タブにありません" } } }
$resolved = @{}
do {
  $progress = $false
  foreach ($id in $researches.Keys) {
    if ($resolved.ContainsKey($id)) { continue }
    if (@($researches[$id].pre | Where-Object { $researches.Contains($_) -and -not $resolved.ContainsKey($_) }).Count -eq 0) { $resolved[$id] = $true; $progress = $true }
  }
} while ($progress)
$cyclic = @($researches.Keys | Where-Object { -not $resolved.ContainsKey($_) })
if ($cyclic.Count -gt 0) { Add-Err $Tabs.researches 0 "前提が循環しています: $($cyclic -join ', ')" }
# どの研究も解放しない魔法作物・機械は、誰も使えない
foreach ($c in $magicCrops.Keys) { if (-not $unlockedBy.ContainsKey("crop:$c")) { Add-Warn $Tabs.researches 0 "魔法作物「$c」を解放する研究がありません(誰も植えられません)" } }
foreach ($m in $MachineIds) { if (-not $unlockedBy.ContainsKey("machine:$m")) { Add-Warn $Tabs.researches 0 "機械「$m」を解放する研究がありません(誰も置けません)" } }

# レシピの書き出し(研究がそのレシピを解放するなら locked:1b。どの研究にも無いレシピは最初から作れる)
$recipeDecls = New-Object System.Collections.Generic.List[string]
foreach ($id in $recipes.Keys) {
  $locked = if ($unlockedBy.ContainsKey("recipe:$id")) { ',locked:1b' } else { '' }
  $recipeDecls.Add("data modify storage test: asset.recipe.$id set value {$($recipes[$id].snbt)$locked}")
  $recipeDecls.Add("data modify storage test: asset.recipe_ids append value `"$id`"")
}
foreach ($key in $recipeIndex.Keys) {
  $e = $recipeIndex[$key]
  $recipeDecls.Add("data modify storage test: asset.recipe_index.`"$key`" set value {recipe:`"$($e.recipe)`",need:[$($e.need -join ',')]}")
}

# ---------------------------------------------------------------- 条件と処理(会話・クエスト・NPCの入口で使う。ここで関数に変換する)

# 書き方の文字列を mcfunction に変換する。ゲーム中には文字列を読み解かないので、書き方の誤りはここで見つかる。
#   条件: test:talk/generated/cond/c<n>(満たせば return 1)。@s = プレイヤー(oh_my_dat は @s を指していること)
#   処理: test:talk/generated/act/a<n>(順に行う)。@s = プレイヤー
# 同じ文字列は1つの関数にまとめる。$genFns(相対パス => 本体の行)は、下の「生成」で $outputs に足す
$genFns = [ordered]@{}
# 職業スキルのツリー表示(アドバンスメント)を、canonical な解放・習得フラグに合わせて付与・剥奪するだけの関数。SP/MP・canonical な状態は変えない
$genFns['job\advancement\sync.mcfunction'] = @(
  '# 職業ツリーの見た目(アドバンスメント)を、今の解放・習得フラグに合わせて付与・剥奪するだけ(SP/MP・canonicalな状態は変えない)',
  '# @context 同期するプレイヤー',
  '',
  'function #oh_my_dat:please',
  ''
) + $advSyncLines
$condFns = @{}; $actFns = @{}
$flagWrites = @{}; $flagReads = New-Object System.Collections.Generic.List[object]
$OMD = 'oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4]'
# 中身は後の節で入る(クエスト・NPC)。条件と処理は、そこで初めて使う
$quests = [ordered]@{}

function Flag-Path([string]$scope, [string]$name) { if ($scope -eq 'story') { return "storage test: story.flag.$name" } else { return "storage $OMD.test.flag.$name" } }
function Quest-Path([string]$id) { if ($quests[$id].main) { return "storage test: story.quest.$id" } else { return "storage $OMD.test.quest.$id" } }
function Range-Of([string]$op, [string]$v) { switch ($op) { '=' { return $v } '>=' { return "$v.." } '<=' { return "..$v" } } }
function Gen-FnName([string]$rel) { return 'test:' + ($rel -replace '\\', '/' -replace '\.mcfunction$', '') }
function Split-Clauses([string]$text) { return @($text -split ';' | ForEach-Object { $_.Trim() } | Where-Object { $_ -ne '' }) }

# 条件の文字列 → 関数名(誤りなら $null)。空なら $null を返さず '' を返す(条件無し)
function Compile-Cond($tab, $row, $col, [string]$text) {
  $text = $text.Trim()
  if ($text -eq '') { return '' }
  if ($condFns.ContainsKey($text)) { return $condFns[$text] }
  $lines = @("# 条件: $text", '')
  $ok = $true
  foreach ($c in (Split-Clauses $text)) {
    if ($c -match '^(story|flag):([a-z0-9_]+)(>=|<=|=)(-?\d+)$') {
      $script:flagReads.Add(@{ key = "$($Matches[1]):$($Matches[2])"; tab = $tab; row = $row })
      $lines += 'scoreboard players set #cv test.temporary 0'
      $lines += "execute store result score #cv test.temporary run data get $(Flag-Path $Matches[1] $Matches[2])"
      $lines += "execute unless score #cv test.temporary matches $(Range-Of $Matches[3] $Matches[4]) run return 0"
    } elseif ($c -match '^quest:([a-z0-9_]+)=(none|active|done)$') {
      if (-not $quests.Contains($Matches[1])) { Add-Err $tab $row "「$col」のクエスト「$($Matches[1])」が「クエスト」タブにありません"; $ok = $false; continue }
      $p = Quest-Path $Matches[1]
      if ($Matches[2] -eq 'none') { $lines += "execute if data $p{state:`"active`"} run return 0"; $lines += "execute if data $p{state:`"done`"} run return 0" }
      else { $lines += "execute unless data $p{state:`"$($Matches[2])`"} run return 0" }
    } elseif ($c -match '^stage:([a-z0-9_]+)=(\d+)$') {
      if (-not $quests.Contains($Matches[1])) { Add-Err $tab $row "「$col」のクエスト「$($Matches[1])」が「クエスト」タブにありません"; $ok = $false; continue }
      $p = Quest-Path $Matches[1]
      $lines += "execute unless data $p{state:`"active`"} run return 0"
      $lines += "execute store result score #cv test.temporary run data get $p.stage"
      $lines += "execute unless score #cv test.temporary matches $($Matches[2]) run return 0"
    } elseif ($c -match '^research:([a-z0-9_]+)$') {
      if (-not $researches.Contains($Matches[1])) { Add-Err $tab $row "「$col」の研究「$($Matches[1])」が「研究」タブにありません"; $ok = $false; continue }
      $lines += "execute unless data storage $OMD.test.research.done.$($Matches[1]) run return 0"
    } elseif ($c -match '^has:(.+)$') {
      $it = Item-Spec $tab $row $col $Matches[1]
      if ($null -eq $it) { $ok = $false; continue }
      $lines += "execute store result score #cv test.temporary run clear @s $($it.pred) 0"
      $lines += "execute unless score #cv test.temporary matches $($it.n).. run return 0"
    } elseif ($c -match '^money>=(\d+)$') {
      $lines += 'execute store result score #cv test.temporary run function test:money/total'
      $lines += "execute unless score #cv test.temporary matches $($Matches[1]).. run return 0"
    } elseif ($c -match '^bank>=(\d+)$') {
      $lines += "execute unless score @s test.money matches $($Matches[1]).. run return 0"
    } else {
      Add-Err $tab $row "「$col」の条件「$c」の書き方が違います(story: / flag: / quest: / stage: / research: / has: / money>= / bank>=)"; $ok = $false
    }
  }
  if (-not $ok) { return $null }
  $rel = "talk\generated\cond\c$($condFns.Count + 1).mcfunction"
  $script:genFns[$rel] = $lines + 'return 1'
  $fn = Gen-FnName $rel
  $script:condFns[$text] = $fn
  return $fn
}

# 処理の文字列 → 関数名(誤りなら $null)。空なら ''
function Compile-Act($tab, $row, $col, [string]$text) {
  $text = $text.Trim()
  if ($text -eq '') { return '' }
  if ($actFns.ContainsKey($text)) { return $actFns[$text] }
  $lines = @("# 処理: $text", '')
  $ok = $true
  foreach ($c in (Split-Clauses $text)) {
    if ($c -match '^start:([a-z0-9_]+)$') {
      if (-not $quests.Contains($Matches[1])) { Add-Err $tab $row "「$col」のクエスト「$($Matches[1])」が「クエスト」タブにありません"; $ok = $false; continue }
      $lines += "function test:quest/start {id:`"$($Matches[1])`"}"
    } elseif ($c -match '^(story|flag):([a-z0-9_]+)(\+=|=)(-?\d+)$') {
      $script:flagWrites["$($Matches[1]):$($Matches[2])"] = $true
      $p = Flag-Path $Matches[1] $Matches[2]; $v = [int]$Matches[4]
      if ($Matches[3] -eq '=') { $lines += "data modify $p set value $v" }
      else {
        $lines += 'scoreboard players set #cv test.temporary 0'
        $lines += "execute store result score #cv test.temporary run data get $p"
        if ($v -ge 0) { $lines += "scoreboard players add #cv test.temporary $v" } else { $lines += "scoreboard players remove #cv test.temporary $(-$v)" }
        $lines += "execute store result $p int 1 run scoreboard players get #cv test.temporary"
      }
    } elseif ($c -match '^give:(.+)$') {
      $it = Item-Spec $tab $row $col $Matches[1]
      if ($null -eq $it) { $ok = $false; continue }
      $lines += "function test:craft/custom/out/$($it.kind) {id:`"$($it.id)`"}"
      $lines += "data modify storage test: loot.item.count set value $($it.n)"
      $lines += 'execute at @s run function test:item/drop_at'
    } elseif ($c -match '^take:(.+)$') {
      $it = Item-Spec $tab $row $col $Matches[1]
      if ($null -eq $it) { $ok = $false; continue }
      $lines += "clear @s $($it.pred) $($it.n)"
    } elseif ($c -match '^money:\+(\d+)$') { $lines += "function test:money/add {n:$($Matches[1])}" }
    elseif ($c -match '^money:-(\d+)$') { $lines += "function test:money/pay {n:$($Matches[1])}" }
    elseif ($c -match '^coin:\+(\d+)$') { $lines += "function test:money/give_coins {n:$($Matches[1])}" }
    elseif ($c -match '^exp:\+(\d+)$') { $lines += "scoreboard players add @s test.status.exp $($Matches[1])" }
    else {
      Add-Err $tab $row "「$col」の処理「$c」の書き方が違います(start: / story: / flag: / give: / take: / money:+ / money:- / coin:+ / exp:+)"; $ok = $false
    }
  }
  if (-not $ok) { return $null }
  $rel = "talk\generated\act\a$($actFns.Count + 1).mcfunction"
  $script:genFns[$rel] = $lines
  $fn = Gen-FnName $rel
  $script:actFns[$text] = $fn
  return $fn
}

# ---------------------------------------------------------------- クエスト(読み取り。条件と処理が quest:/stage:/start: でクエストを見るので、会話より先に読む)

foreach ($r in $data.quests) {
  $tab = $Tabs.quests; $n = $r.__row
  $id = Cell $r 'id'
  if (-not (Check-Id $tab $n 'id' $id)) { continue }
  if ($quests.Contains($id)) { Add-Err $tab $n "id「$id」が重複しています"; continue }
  $name = Cell $r '名前'; $kind = Cell $r '種類'
  if ($name -eq '') { Add-Err $tab $n '「名前」が空です' }
  if ($kind -ne 'main' -and $kind -ne 'sub') { Add-Err $tab $n "「種類」($kind) は main / sub にしてください"; continue }
  $quests[$id] = @{ name = $name; main = ($kind -eq 'main'); desc = (Cell $r '説明'); reward = (Cell $r '報酬'); row = $n; stages = [ordered]@{} }
}
foreach ($r in $data.quest_stages) {
  $tab = $Tabs.quest_stages; $n = $r.__row
  $q = Cell $r 'クエスト'; $st = Cell $r '段階'
  if (-not $quests.Contains($q)) { Add-Err $tab $n "クエスト「$q」が「クエスト」タブにありません"; continue }
  if (-not (Check-Int $tab $n '段階' $st 1)) { continue }
  if ($quests[$q].stages.Contains("$([int]$st)")) { Add-Err $tab $n "クエスト「$q」の段階 $st が重複しています"; continue }
  $quests[$q].stages["$([int]$st)"] = $r
}
foreach ($q in $quests.Keys) {
  $c = $quests[$q].stages.Count
  if ($c -eq 0) { Add-Err $Tabs.quests $quests[$q].row "クエスト「$q」の段階が「クエストの段階」タブにありません"; continue }
  for ($s = 1; $s -le $c; $s++) { if (-not $quests[$q].stages.Contains("$s")) { Add-Err $Tabs.quest_stages 0 "クエスト「$q」の段階は1から順に書いてください($s がありません)" } }
}

# ---------------------------------------------------------------- 店

# asset.shop.<店> = {items:[{kind, id, count, buy, sell}]}(buy / sell は値段。買えない・売れないものは -1)。
# 売りの関数 test:shop/generated/sell/<店>(@s = 店のトロッコ): 売値のある品物ごとに、売る枠 14〜17 のどれかが合えば売る
$shops = [ordered]@{}
foreach ($r in $data.shops) {
  $tab = $Tabs.shops; $n = $r.__row
  $sid = Cell $r '店'
  if (-not (Check-Id $tab $n '店' $sid)) { continue }
  $cnt = Cell $r '個数'; $buy = Cell $r '買値'; $sell = Cell $r '売値'
  if ($cnt -eq '') { $cnt = '1' }
  if (-not (Check-Int $tab $n '個数' $cnt 1)) { continue }
  $it = Item-Spec $tab $n '品物' "$(Cell $r '品物')*$cnt"
  if ($null -eq $it) { continue }
  if ($buy -eq '' -and $sell -eq '') { Add-Err $tab $n '「買値」と「売値」のどちらかは書いてください'; continue }
  if ($buy -ne '' -and -not (Check-Int $tab $n '買値' $buy 0)) { continue }
  if ($sell -ne '' -and -not (Check-Int $tab $n '売値' $sell 0)) { continue }
  if (-not $shops.Contains($sid)) { $shops[$sid] = @{ items = @(); sell = @() } }
  $b = if ($buy -eq '') { -1 } else { $buy }; $s = if ($sell -eq '') { -1 } else { $sell }
  $shops[$sid].items += "{kind:`"$($it.kind)`",id:`"$($it.id)`",count:$cnt,buy:$b,sell:$s}"
  if ($sell -ne '') { foreach ($slot in 14..17) { $shops[$sid].sell += "execute if items entity @s container.$slot $($it.pred) run function test:npc/cart/shop/sell_slot {slot:$slot,count:$cnt,price:$sell}" } }
}
$shopDecls = New-Object System.Collections.Generic.List[string]
foreach ($sid in $shops.Keys) {
  $shopDecls.Add("data modify storage test: asset.shop.$sid set value {items:[$($shops[$sid].items -join ',')]}")
  $shopDecls.Add("data modify storage test: asset.shop_ids append value `"$sid`"")
  $genFns["shop\generated\sell\$sid.mcfunction"] = @("# 店「$sid」の売り(売る枠 14〜17 のうち、この店が買い取るものを売る)", '# @context 店のトロッコ', '') + $shops[$sid].sell
}

# ---------------------------------------------------------------- 作り方(メニューの「作り方」の画面)

# asset.howto.cats = [{id, label}]、asset.howto.list.<分類> = [{k, label}](k = <種類>_<id>)、asset.howto.page.<k> = {title, lines:[テキスト…]}。
# 入手先(ドロップ・店・精錬・加工・レシピ・工房)と使い道を、ほかのタブから集めて文にする
$howtoCats = [ordered]@{ material = '素材'; machine = '機械'; tool = '道具と種'; consumable = '消耗品とルーン'; gear = '武器と防具' }
$howtoCatOf = @{ material = 'material'; ore = 'material'; machine_part = 'machine'; machine_egg = 'machine'; wrench = 'machine'; station_egg = 'machine'; factory_key = 'machine'
  pickaxe = 'tool'; gather_tool = 'tool'; scanner = 'tool'; magic_seed = 'tool'; vanilla = 'tool'; rune = 'consumable'; consumable = 'consumable'; weapon = 'gear'; equipment = 'gear' }
$MachineNames = @{}
foreach ($m in [regex]::Matches($machineBody, '(?m)^data modify storage test: asset\.machine\.([a-z0-9_]+) set value \{name:"([^"]+)"')) { $MachineNames[$m.Groups[1].Value] = $m.Groups[2].Value }
$howtoName = @{ 'vanilla:coal' = '石炭' }
foreach ($r in $data.recipes) { $k = Cell $r '出るもの'; if ($k -notmatch ':') { $k = "$($k):$k" }; if (-not $howtoName.ContainsKey($k)) { $howtoName[$k] = Cell $r '名前' } }
foreach ($k in $materials.Keys) { $howtoName["material:$k"] = $materials[$k].name }
foreach ($r in $data.ores) { $howtoName["ore:$(Cell $r 'id')"] = Cell $r '名前' }
foreach ($r in $data.pickaxes) { $howtoName["pickaxe:$(Cell $r 'id')"] = Cell $r '名前' }
foreach ($r in $data.gather_tools) { $howtoName["gather_tool:$(Cell $r 'id')"] = Cell $r '名前' }
foreach ($r in $data.runes) { $howtoName["rune:$(Cell $r 'id')"] = Cell $r '名前' }
foreach ($r in $data.consumables) { $howtoName["consumable:$(Cell $r 'id')"] = Cell $r '名前' }
foreach ($r in $data.weapons) { $howtoName["weapon:$(Cell $r 'id')"] = Cell $r '名前' }
foreach ($r in $data.equipment) { $howtoName["equipment:$(Cell $r 'id')"] = Cell $r '名前' }
$howto = [ordered]@{}
function Howto-Entry([string]$key) { if (-not $howto.Contains($key)) { $howto[$key] = @{ get = @(); use = @() } }; return $howto[$key] }
function Howto-Text([string]$text, [string]$color) { return "{text:`"$(Esc $text)`",color:`"$color`"}" }
function Howto-Get([string]$key, $lines) { $e = Howto-Entry $key; $e.get += @($lines) }
function Howto-Use([string]$key, [string]$what) { $e = Howto-Entry $key; if ($e.use -notcontains $what) { $e.use += $what } }
function Howto-Label([string]$key) { if ($howtoName.ContainsKey($key)) { return $howtoName[$key] } else { return ($key -replace '^[a-z_]+:', '') } }
function Howto-Count([string]$name, [int]$n) { if ($n -gt 1) { return "$name×$n" } else { return $name } }
foreach ($k in $materials.Keys) { [void](Howto-Entry "material:$k") }
$gatherNames = @{}; foreach ($r in $data.gathers) { $gatherNames[(Cell $r 'id')] = Cell $r '名前' }
$enemyNames = @{}; foreach ($r in $data.enemies) { $enemyNames[(Cell $r 'id')] = Cell $r '名前' }
foreach ($r in $data.drops) {
  $src = Cell $r '元'; $it = Cell $r 'アイテム'
  switch (Cell $r '種類') {
    '敵' { if ("$($enemyNames[$src])" -ne '') { Howto-Get "material:$it" (Howto-Text "敵: $($enemyNames[$src])" 'white') } }
    '採取' { Howto-Get "material:$it" (Howto-Text "採取: $($gatherNames[$src])" 'white') }
    '釣り' { $t = if ($src -match 'night') { '釣り(夜)' } else { '釣り' }; $t = Howto-Text $t 'white'; if ((Howto-Entry "material:$it").get -notcontains $t) { Howto-Get "material:$it" $t } }
  }
}
foreach ($r in $data.veins) { Howto-Get "ore:$(Cell $r '原石')" (Howto-Text "鉱山(ツルハシのランク$(Cell $r '必要ランク')以上)" 'white') }
foreach ($r in $data.magic_crops) { Howto-Get "material:$(Cell $r 'エッセンス')" (Howto-Text "魔法作物: $(Cell $r '名前')" 'white') }
foreach ($r in $data.shops) { if ((Cell $r '買値') -ne '') { $k = Cell $r '品物'; if ($k -notmatch ':') { $k = "$($k):$k" }; $c = Cell $r '個数'; $c = if ($c -eq '') { 1 } else { [int]$c }; Howto-Get $k (Howto-Text "店: $(Cell $r '買値')G$(if ($c -gt 1) { " / $($c)個" })" 'white') } }
foreach ($t in @(@('refine_main', '精錬炉', '(加工するほど増える)'), @('refine_by', '精錬炉', '(副産物)'))) { foreach ($r in $data[$t[0]]) {
  $o = "ore:$(Cell $r '原石')"; $m = "material:$(Cell $r '素材')"
  Howto-Get $m (Howto-Text "$($t[1]): $(Howto-Label $o)$($t[2])" 'white'); Howto-Use $o (Howto-Label $m)
} }
foreach ($r in $data.pre_by) { Howto-Get "material:$(Cell $r '素材')" (Howto-Text "$($MachineNames[(Cell $r '機械')]): $(Howto-Label "ore:$(Cell $r '原石')")(副産物)" 'white') }
foreach ($p in $processRows) {
  $parts = @($p.ins | ForEach-Object { Howto-Count (Howto-Label "$($_.kind):$($_.id)") $_.n })
  if ($p.fluid) { $parts += "$($fluidNames[$p.fluid.id])$($p.fluid.n)" }
  $line = "$($MachineNames[$p.machine]): $($parts -join ' + ')"
  $results = @($p.outs | ForEach-Object { @{ key = "material:$($_.it.id)"; n = $_.it.n; chance = $_.chance } })
  if ($p.fluid_out) { $results += @{ key = "material:cell_$($p.fluid_out.id)"; n = $p.fluid_out.n; chance = 0 } }
  foreach ($o in $results) {
    $tail = if ($o.chance -gt 0) { "($($o.chance)%)" } elseif ($o.n -gt 1) { " → $($o.n)個" } else { '' }
    Howto-Get $o.key (Howto-Text "$line$tail" 'white')
    foreach ($i in $p.ins) { Howto-Use "$($i.kind):$($i.id)" (Howto-Label $o.key) }
    if ($p.fluid) { Howto-Use "material:cell_$($p.fluid.id)" (Howto-Label $o.key) }
  }
}
foreach ($r in $data.recipes) {
  $k = Cell $r '出るもの'; if ($k -notmatch ':') { $k = "$($k):$k" }
  $id = Cell $r 'id'
  if (-not $recipes.Contains($id)) { continue }
  $n = [int](Cell $r '個数'); $legend = @(); $label = Howto-Label $k
  foreach ($q in (Parse-Pairs $Tabs.recipes $r.__row '材料' (Cell $r '材料') ';').GetEnumerator()) {
    $spec = $q.Value -split '\*'; $ik = $spec[0]; $in = if ($spec.Count -gt 1) { [int]$spec[1] } else { 1 }
    $legend += "$($q.Key) $(Howto-Count (Howto-Label $ik) $in)"
    Howto-Use $ik $label
  }
  $lines = @(Howto-Text "クラフター$(if ($n -gt 1) { " → $($n)個" })" 'white')
  foreach ($row in ("$($r.'形')" -split '/')) { if ($row.Trim(' ', '.') -ne '') { $lines += Howto-Text "  $(($row.ToCharArray() | ForEach-Object { if ($_ -eq '.' -or $_ -eq ' ') { '・' } else { [string]$_ } }) -join ' ')" 'aqua' } }
  $lines += Howto-Text "  $($legend -join ' / ')" 'gray'
  if ($unlockedBy.ContainsKey("recipe:$id")) { $rs = $unlockedBy["recipe:$id"]; $rn = @($data.researches | Where-Object { (Cell $_ 'id') -eq $rs } | ForEach-Object { Cell $_ '名前' })[0]; $lines += Howto-Text "  研究: $rn" 'yellow' }
  Howto-Get $k $lines
}
foreach ($r in $data.forge_recipes) {
  $w = "weapon:$(Cell $r '武器id')"; $m = "material:$(Cell $r '素材')"; $c = Cell $r '触媒'
  Howto-Get $w (Howto-Text "工房: $(Howto-Label $m)$(if ($c -ne 'none') { " + $(Howto-Label "material:$c")" })" 'white'); Howto-Use $m (Howto-Label $w)
  if ($c -ne 'none') { Howto-Use "material:$c" (Howto-Label $w) }
}
foreach ($r in $data.workshop_recipes) {
  $e = "equipment:$(Cell $r '装備id')"; $m = "material:$(Cell $r '素材')"; $pt = Cell $r '部位'
  $pat = @($materials.Keys | Where-Object { $materials[$_].role -eq 'pattern' -and $materials[$_].part -eq $pt })[0]
  Howto-Get $e (Howto-Text "工房: $(Howto-Label $m) + $(Howto-Label "material:$pat")" 'white'); Howto-Use $m (Howto-Label $e); Howto-Use "material:$pat" (Howto-Label $e)
}
foreach ($k in $materials.Keys) {
  $what = if ($materials[$k].mod) { $materials[$k].mod } elseif ($materialEffects.Contains($k)) { $materialEffects[$k].first } else { '' }
  if ($what -ne '') { Howto-Use "material:$k" "改造($what)" }
}
foreach ($u in $altarUses) { Howto-Use "material:$($u.mat)" $u.name }
$howtoDecls = New-Object System.Collections.Generic.List[string]
$howtoDecls.Add("data modify storage test: asset.howto set value {cats:[$(@($howtoCats.Keys | ForEach-Object { '{id:"' + $_ + '",label:"' + $howtoCats[$_] + '"}' }) -join ',')],list:{},page:{}}")
foreach ($cat in $howtoCats.Keys) {
  $entries = @()
  foreach ($key in $howto.Keys) {
    $kind = ($key -split ':', 2)[0]
    if ($howtoCatOf[$kind] -ne $cat) { continue }
    $e = $howto[$key]; $k = $key -replace ':', '_'
    $lines = @()
    if ($e.get.Count -gt 0) { $lines += Howto-Text '入手と作り方' 'gold'; $lines += $e.get }
    if ($e.use.Count -gt 0) { $lines += Howto-Text '使い道' 'gold'; $lines += Howto-Text ($e.use -join '、') 'white' }
    if ($breakdowns.Contains($key)) { $lines += Howto-Text '分解' 'gold'; $lines += Howto-Text $breakdowns[$key] 'white' }
    if ($lines.Count -eq 0) { $lines += Howto-Text 'まだ分からない' 'gray' }
    $entries += "{k:`"$k`",label:`"$(Esc (Howto-Label $key))`"}"
    $howtoDecls.Add("data modify storage test: asset.howto.page.$k set value {title:`"$(Esc (Howto-Label $key))`",lines:[$($lines -join ',')]}")
  }
  $howtoDecls.Add("data modify storage test: asset.howto.list.$cat set value [$($entries -join ',')]")
}

# ---------------------------------------------------------------- NPC

# asset.npc.<id> = {id, name, kind, body, x, y, z, yaw, role, shop, counter?, entry?}。body は summon <kind> にそのまま渡す中身。
#   role: talk(会話)/ shop(店員。shop = 店のid)/ bank(銀行員)。店員・銀行員は counter:1b(目線を合わせるとトロッコが出る)。
#   entry:1b は入口があるもの(test:npc/generated/entry/<id>)。置くのは test:npc/place/(両方のマップの同じ座標)
$npcs = [ordered]@{}
$npcDecls = New-Object System.Collections.Generic.List[string]
foreach ($r in $data.npcs) {
  $tab = $Tabs.npcs; $n = $r.__row
  $id = Cell $r 'id'
  if (-not (Check-Id $tab $n 'id' $id)) { continue }
  if ($npcs.Contains($id)) { Add-Err $tab $n "id「$id」が重複しています"; continue }
  $name = Cell $r '名前'; $look = Cell $r '見た目'; $yaw = Cell $r '向き'; $role = Cell $r '役割'; $entry = Cell $r '入口'
  $ok = $true
  if ($name -eq '') { Add-Err $tab $n '「名前」が空です'; $ok = $false }
  $pos = Parse-Ints $tab $n '座標' (Cell $r '座標') 3 '120 64 -30'
  if ($null -eq $pos) { $ok = $false }
  if ($yaw -eq '') { $yaw = '0' }
  if ($yaw -notmatch $NumPattern) { Add-Err $tab $n "「向き」($yaw) が数値ではありません"; $ok = $false }
  $nameSnbt = "CustomName:{text:`"$(Esc $name)`",color:`"yellow`"},CustomNameVisible:1b"
  $tags = "Tags:[`"npc_body`",`"npc.$id`"]"
  $rot = "Rotation:[$($yaw)f,0f]"
  $kind = ''; $body = ''
  if ($look -match '^mannequin:texture:(.+)$') {
    $kind = 'mannequin'; $body = "{profile:{texture:`"$(Esc $Matches[1])`"},immovable:1b,hide_description:1b,Invulnerable:1b,Silent:1b,$nameSnbt,$tags,$rot}"
  } elseif ($look -match '^mannequin:([A-Za-z0-9_]{1,16})$') {
    $kind = 'mannequin'; $body = "{profile:{name:`"$($Matches[1])`"},immovable:1b,hide_description:1b,Invulnerable:1b,Silent:1b,$nameSnbt,$tags,$rot}"
  } elseif ($look -match '^villager:([a-z_]+):([a-z_]+)$') {
    $kind = 'villager'; $body = "{NoAI:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,VillagerData:{profession:`"minecraft:$($Matches[1])`",type:`"minecraft:$($Matches[2])`",level:1},Offers:{Recipes:[]},$nameSnbt,$tags,$rot}"
  } else { Add-Err $tab $n "「見た目」($look) は mannequin:<プレイヤー名> / mannequin:texture:<テクスチャ> / villager:<職業>:<地域> のどれかにしてください"; $ok = $false }
  $shop = ''
  if ($role -eq '') { $role = 'talk' }
  if ($role -match '^shop:([a-z0-9_]+)$') {
    $shop = $Matches[1]; $role = 'shop'
    if (-not $shops.Contains($shop)) { Add-Err $tab $n "店「$shop」が「店」タブにありません"; $ok = $false }
  }
  elseif ($role -ne 'talk' -and $role -ne 'bank') { Add-Err $tab $n "「役割」($role) は talk / shop:<店のid> / bank のどれかにしてください"; $ok = $false }
  if (-not $ok) { continue }
  $counter = if ($role -ne 'talk') { ',counter:1b' } else { '' }
  # 書き出しは会話・クエストの後(入口があるか・クエストのフックがあるかの印を付けるため。下の「NPCの書き出し」)
  $npcs[$id] = @{ name = $name; role = $role; shop = $shop; entry = $entry; row = $n
    snbt = "id:`"$id`",name:`"$(Esc $name)`",kind:`"$kind`",body:$body,x:$($pos[0]),y:$($pos[1]),z:$($pos[2]),yaw:$($yaw)f,role:`"$role`",shop:`"$shop`"$counter" }
}

# ---------------------------------------------------------------- 会話(ノード)と NPC の入口

# 1つのノードは関数 test:talk/generated/node/<id> になる(@s = 話しかけた人、実行位置 = NPC。test:talk/goto が呼ぶ)。
#   全員のノードはパーティがそろっているか確かめ、本文を出し、処理を行い、ボタン(次へ・条件を満たす選択肢)を出す
$nodes = [ordered]@{}
foreach ($r in $data.dialogues) {
  $tab = $Tabs.dialogues; $n = $r.__row
  $id = Cell $r 'id'
  if (-not (Check-Id $tab $n 'id' $id)) { continue }
  if ($nodes.Contains($id)) { Add-Err $tab $n "id「$id」が重複しています"; continue }
  $nodes[$id] = $r
}
foreach ($id in $nodes.Keys) {
  $r = $nodes[$id]; $tab = $Tabs.dialogues; $n = $r.__row
  $speaker = Cell $r '話す人'; $text = Cell $r '本文'; $next = Cell $r '次'; $choiceText = Cell $r '選択肢'; $act = Cell $r '処理'; $all = (Cell $r '全員') -eq 'yes'
  $ok = $true
  if ($text -eq '') { Add-Err $tab $n '「本文」が空です'; $ok = $false }
  $who = ''
  if ($speaker -eq 'player') { $who = '{text:"[",color:"aqua"},{selector:"@s",color:"aqua"},{text:"] ",color:"aqua"},' }
  elseif ($speaker -ne '') {
    if ($npcs.Contains($speaker)) { $who = "{text:`"[$(Esc $npcs[$speaker].name)] `",color:`"yellow`"}," } else { Add-Err $tab $n "話す人「$speaker」が「NPC」タブにありません(player か空も書けます)"; $ok = $false }
  }
  $body = if ($speaker -eq '') { "{text:`"$(Esc $text)`",color:`"gray`"}" } else { "{text:`"$(Esc $text)`",color:`"white`"}" }
  $buttons = @()
  if ($next -ne '') {
    if (-not $nodes.Contains($next)) { Add-Err $tab $n "次のノード「$next」が「会話」タブにありません"; $ok = $false }
    if ($choiceText -ne '') { Add-Err $tab $n '「次」と「選択肢」は、どちらか一方だけ書いてください'; $ok = $false }
    $buttons += "function test:talk/btn {i:1,label:`"次へ`",node:`"$next`"}"
  }
  $choices = @($choiceText -split '\|' | ForEach-Object { $_.Trim() } | Where-Object { $_ -ne '' })
  if ($choices.Count -gt 9) { Add-Err $tab $n "「選択肢」は9個までにしてください(今は $($choices.Count) 個)"; $ok = $false }
  $i = 0
  foreach ($c in $choices) {
    $i++
    if ($c -notmatch '^(.+?)\s*=>\s*([a-z0-9_]+)\s*(\?\s*(.+))?$') { Add-Err $tab $n "「選択肢」の「$c」は ラベル => ノード(? 条件)の形で書いてください"; $ok = $false; continue }
    $label = $Matches[1].Trim(); $to = $Matches[2]; $cond = if ($Matches[4]) { $Matches[4] } else { '' }
    if (-not $nodes.Contains($to)) { Add-Err $tab $n "選択肢のノード「$to」が「会話」タブにありません"; $ok = $false; continue }
    $cf = Compile-Cond $tab $n '選択肢' $cond
    if ($null -eq $cf) { $ok = $false; continue }
    $btn = "function test:talk/btn {i:$i,label:`"$(Esc $label)`",node:`"$to`"}"
    if ($cf -ne '') { $btn = "execute if function $cf run $btn" }
    $buttons += $btn
  }
  $af = Compile-Act $tab $n '処理' $act
  if ($null -eq $af) { $ok = $false }
  if (-not $ok) { continue }
  $tgt = if ($all) { '@a[distance=..16]' } else { '@s' }
  $lines = @("# 会話のノード「$id」(スプレッドシートの「会話」タブ)。実行位置 = NPC", '# @context 話しかけた人', '')
  if ($all) { $lines += 'execute unless function test:talk/party_ready run return run function test:talk/not_ready' }
  $lines += "function test:talk/begin {node:`"$id`"}"
  if ($next -ne '') { $lines += "data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.talk.next set value `"$next`"" }
  else { $lines += 'function test:talk/skip/stop' }
  $lines += "execute unless entity @s[tag=talk_skipping] run tellraw $tgt `"`""
  $lines += "execute unless entity @s[tag=talk_skipping] run tellraw $tgt [$who$body]"
  if ($af -ne '') { $lines += "function $af" }
  $lines += $buttons
  $lines += 'function test:talk/finish'
  $genFns["talk\generated\node\$id.mcfunction"] = $lines
}

# NPC の入口: 「条件 => ノード | … | => ノード」。上から最初に条件を満たしたノードで会話を始める(最後は条件無し)
foreach ($nid in $npcs.Keys) {
  $np = $npcs[$nid]; $tab = $Tabs.npcs; $n = $np.row
  if ($np.entry -eq '') {
    if ($np.role -eq 'talk') { Add-Err $tab $n "会話の NPC(役割 talk)には「入口」が要ります" }
    continue
  }
  $parts = @($np.entry -split '\|' | ForEach-Object { $_.Trim() } | Where-Object { $_ -ne '' })
  $lines = @("# NPC「$nid」の入口(スプレッドシートの「NPC」タブ)", '# @context 話しかけた人', '')
  $ok = $true
  for ($k = 0; $k -lt $parts.Count; $k++) {
    if ($parts[$k] -notmatch '^(.*?)\s*=>\s*([a-z0-9_]+)$') { Add-Err $tab $n "「入口」の「$($parts[$k])」は 条件 => ノード の形で書いてください"; $ok = $false; continue }
    $cond = $Matches[1].Trim(); $to = $Matches[2]
    if (-not $nodes.Contains($to)) { Add-Err $tab $n "入口のノード「$to」が「会話」タブにありません"; $ok = $false; continue }
    $start = "function test:talk/start {npc:`"$nid`",node:`"$to`"}"
    if ($k -eq $parts.Count - 1) {
      if ($cond -ne '') { Add-Err $tab $n '「入口」の最後は条件無し(=> ノード)にしてください'; $ok = $false }
      $lines += $start
    } else {
      if ($cond -eq '') { Add-Err $tab $n '「入口」の条件無し(=> ノード)は最後にだけ書けます'; $ok = $false; continue }
      $cf = Compile-Cond $tab $n '入口' $cond
      if ($null -eq $cf) { $ok = $false; continue }
      $lines += "execute if function $cf run return run $start"
    }
  }
  if ($ok) { $genFns["npc\generated\entry\$nid.mcfunction"] = $lines }
}

# ---------------------------------------------------------------- クエスト(段階のフックと報酬)

# asset.quest.<id> = {id, name, main, desc, last, reward?, stages:{s<段階>:{goal, count, desc}}}。状態はサブが oh_my_dat の test.quest.<id>、
# メインが storage test: story.quest.<id>(= {state, stage, count})。段階を進めるのは test:quest/、どこで進むかは下のフック:
#   kill   : test:quest/generated/kill(@s = 倒した敵。battle/reward/grant から)
#   reach  : test:quest/generated/reach(毎秒。両方のマップの範囲の中の人)
#   deliver / talk: test:quest/generated/npc/<NPC>(その NPC に話しかけたとき、会話の前)
$questDecls = New-Object System.Collections.Generic.List[string]
$killLines = @('# 討伐の段階(test:battle/reward/grant から。報酬を受け取る人は tag=battle_reward_recipient)', '# @context 倒した敵', '')
$reachLines = @('# 場所に行く段階(毎秒。test:action・test:turn の両方で、範囲の中にいる人)', '')
$npcHookLines = [ordered]@{}
foreach ($q in $quests.Keys) {
  $qd = $quests[$q]; $main = if ($qd.main) { '1b' } else { '0b' }
  $stSnbt = @()
  foreach ($s in $qd.stages.Keys) {
    $r = $qd.stages[$s]; $tab = $Tabs.quest_stages; $n = $r.__row
    $goal = Cell $r '目標'; $target = Cell $r '対象'; $cnt = Cell $r '数'; $sdesc = Cell $r '説明'
    if ($cnt -eq '') { $cnt = '1' }
    if (-not (Check-Int $tab $n '数' $cnt 1)) { continue }
    if ($sdesc -eq '') { Add-Err $tab $n '「説明」が空です' }
    $hargs = "{id:`"$q`",stage:$s,need:$cnt,main:$main}"
    switch ($goal) {
      'kill' {
        if (-not $enemies.Contains($target)) { Add-Err $tab $n "敵「$target」が「敵」タブにありません"; continue }
        $killLines += "execute if entity @s[tag=$target] run function test:quest/hit/kill $hargs"
      }
      'reach' {
        $p = Parse-Ints $tab $n '対象' $target 6 '-20 0 -30 -10 5 -20'
        if ($null -eq $p) { continue }
        if ($cnt -ne '1') { Add-Err $tab $n '場所に行く段階(reach)の「数」は1にしてください' }
        $x = [Math]::Min($p[0], $p[3]); $y = [Math]::Min($p[1], $p[4]); $z = [Math]::Min($p[2], $p[5])
        $sel = "x=$x,y=$y,z=$z,dx=$([Math]::Abs($p[3] - $p[0])),dy=$([Math]::Abs($p[4] - $p[1])),dz=$([Math]::Abs($p[5] - $p[2]))"
        $reachLines += "execute in test:action as @a[$sel] run function test:quest/hit/reach $hargs"
        $reachLines += "execute in test:turn as @a[$sel] run function test:quest/hit/reach $hargs"
      }
      'talk' {
        if (-not $npcs.Contains($target)) { Add-Err $tab $n "NPC「$target」が「NPC」タブにありません"; continue }
        if ($cnt -ne '1') { Add-Err $tab $n '別の NPC と話す段階(talk)の「数」は1にしてください' }
        if (-not $npcHookLines.Contains($target)) { $npcHookLines[$target] = @() }
        $npcHookLines[$target] += "function test:quest/hit/talk $hargs"
      }
      'deliver' {
        if ($target -notmatch '^([a-z0-9_]+):(.+)$') { Add-Err $tab $n "納品(deliver)の「対象」($target) は NPCのid:種類:id の形で書いてください"; continue }
        $nid = $Matches[1]; $it = Item-Spec $tab $n '対象' $Matches[2]
        if (-not $npcs.Contains($nid)) { Add-Err $tab $n "NPC「$nid」が「NPC」タブにありません"; continue }
        if ($null -eq $it) { continue }
        if (-not $npcHookLines.Contains($nid)) { $npcHookLines[$nid] = @() }
        $npcHookLines[$nid] += "function test:quest/hit/deliver {id:`"$q`",stage:$s,need:$cnt,main:$main,pred:`"$(Esc $it.pred)`"}"
      }
      default { Add-Err $tab $n "「目標」($goal) は kill / deliver / talk / reach のどれかにしてください"; continue }
    }
    $stSnbt += "s$($s):{goal:`"$goal`",count:$cnt,desc:`"$(Esc $sdesc)`"}"
  }
  $rf = Compile-Act $Tabs.quests $qd.row '報酬' $qd.reward
  $rew = if ($rf) { ",reward:`"$rf`"" } else { '' }
  $questDecls.Add("data modify storage test: asset.quest.$q set value {id:`"$q`",name:`"$(Esc $qd.name)`",main:$main,desc:`"$(Esc $qd.desc)`",last:$($qd.stages.Count)$rew,stages:{$($stSnbt -join ',')}}")
  $questDecls.Add("data modify storage test: asset.quest_ids append value `"$q`"")
}
$genFns['quest\generated\kill.mcfunction'] = $killLines
$genFns['quest\generated\reach.mcfunction'] = $reachLines
foreach ($nid in $npcHookLines.Keys) { $genFns["quest\generated\npc\$nid.mcfunction"] = @("# NPC「$nid」に話しかけたときに進む段階(会話の前)", '# @context 話しかけた人', '') + $npcHookLines[$nid] }

# ---------------------------------------------------------------- NPC の書き出し(入口・クエストのフックの印を付ける)

$npcDecls = New-Object System.Collections.Generic.List[string]
foreach ($nid in $npcs.Keys) {
  $np = $npcs[$nid]
  $flags = ''
  if ($genFns.Contains("npc\generated\entry\$nid.mcfunction")) { $flags += ',entry:1b' }
  if ($genFns.Contains("quest\generated\npc\$nid.mcfunction")) { $flags += ',hooks:1b' }
  $npcDecls.Add("data modify storage test: asset.npc.$nid set value {$($np.snbt)$flags}")
  $npcDecls.Add("data modify storage test: asset.npc_ids append value `"$nid`"")
}

# ---------------------------------------------------------------- 条件で読むフラグの確かめ(どこからも書かれないものは打ち間違いかもしれない)

foreach ($fr in $flagReads) { if (-not $flagWrites.ContainsKey($fr.key)) { Add-Warn $fr.tab $fr.row "フラグ「$($fr.key)」を条件で読んでいますが、どの処理も書いていません(打ち間違いかもしれません)" } }

# ---------------------------------------------------------------- メニュー(G キーとポーズ画面の Dialog のボタン)

# 行の順にボタンを並べ、n 行目のボタンは /trigger test.ui.dialog set n を送る。test:ui/dialog/press が asset.menu[n-1].fn を呼ぶ。
# 関数はプレイヤーとして呼ばれ、その画面を開く(例: research/ui/list)
$menuButtons = New-Object System.Collections.Generic.List[object]
foreach ($r in $data.menu) {
  $tab = $Tabs.menu; $n = $r.__row
  $label = Cell $r '名前'; $fn = Cell $r '関数'
  if ($label -eq '') { Add-Err $tab $n '「名前」が空です'; continue }
  if ($fn -notmatch '^[a-z0-9_]+(/[a-z0-9_]+)*$') { Add-Err $tab $n "「関数」($fn) は test: を付けない関数のパス(例: research/ui/list)にしてください"; continue }
  if (-not (Test-Path -LiteralPath (Join-Path $fnRoot (($fn -replace '/', '\') + '.mcfunction')) -PathType Leaf)) { Add-Err $tab $n "関数 test:$fn がありません"; continue }
  $menuButtons.Add(@{ label = $label; desc = (Cell $r '説明'); fn = $fn })
}
if ($menuButtons.Count -gt 999) { Add-Err $Tabs.menu 0 'ボタンは999個までです' }

# ---------------------------------------------------------------- 誤りがあれば何も書かずに終える

foreach ($w in $Warnings) { Write-Host "  警告: $w" -ForegroundColor Yellow }
if ($Errors.Count -gt 0) {
  Write-Host "誤りが $($Errors.Count) 件あります。ファイルは書き換えていません(取得したタブも data/ に書いていません)。" -ForegroundColor Red
  foreach ($e in $Errors) { Write-Host "  $e" -ForegroundColor Red }
  exit 1
}
foreach ($key in $fetched.Keys) { [IO.File]::WriteAllText((Join-Path $dataDir "$key.csv"), $fetched[$key], $utf8Bom) }

# ---------------------------------------------------------------- 生成

$outputs = [ordered]@{}   # 相対パス(function配下) => 中身

function Fn-Name([string]$rel) { return 'test:' + ($rel -replace '\\', '/' -replace '\.mcfunction$', '') }

$rel = 'init\asset\generated\weapons.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)", '# 武器の宣言(スプレッドシートの「武器」タブ)。asset.<id> に置き、test:asset/weapon/sword/apply {material:<id>} が読む', '')
$outputs[$rel] = $lines + $weaponDecls

foreach ($mat in $forgeByMaterial.Keys) {
  $rel = "craft\weapon\forge\recipe\$mat.mcfunction"
  $lines = @($Header, "#> $(Fn-Name $rel)", "# 素材 $mat のレシピ(スプレッドシートの「鍛冶場レシピ」タブ)。スロット10の触媒(catalyst_kind)ごとに作る武器", '')
  foreach ($cat in $forgeByMaterial[$mat].Keys) {
    $lines += "execute if data storage test: {loot:{catalyst_kind:`"$cat`"}} run function test:asset/weapon/sword/apply {material:`"$($forgeByMaterial[$mat][$cat])`"}"
  }
  $outputs[$rel] = $lines
}

$rel = 'init\asset\equip\generated\items.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)", '# 防具・アクセサリーの宣言(スプレッドシートの「防具」タブ)。asset.equip.items.<id> に置き、test:asset/equip/apply {id} が読む', '')
$outputs[$rel] = $lines + $equipDecls

$rel = 'init\asset\equip\generated\sets.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)",
  '# 防具のシリーズ(スプレッドシートの「シリーズ」「4部位効果」タブ)。test:equip/recalcが着ている部位数を数え、',
  '#   2部位以上: bonus2 のステータス({type,value})を足す / 4部位: bonus4 の特殊効果を有効にする',
  '# bonus4 の1件は {event, kind, params, desc}:',
  '#   event: いつ動くか(magic_cast / attack_hit / damaged。発火場所と文脈はtest:equip/event参照)',
  '#   kind:  何をするか。test:equip/effect/<kind> がparamsをマクロ引数として受け取る',
  '#   desc:  説明文(test:item/weapon/lore/)に出す文',
  '# 新しい効果を作るときは equip/effect/<kind>.mcfunction を1つ書き、スプレッドシートに1行足して再生成する', '')
foreach ($sid in $setIds.Keys) {
  $s = $setIds[$sid]
  $lines += "data modify storage test: asset.equip.sets append value {id:`"$sid`",label:`"$(Esc $s.label)`",bonus2:[$($s.bonus2 -join ',')],bonus4:[$($s.bonus4 -join ',')]}"
}
$outputs[$rel] = $lines

foreach ($mat in $workshopByMaterial.Keys) {
  $rel = "craft\equip\recipe\$mat.mcfunction"
  $lines = @($Header, "#> $(Fn-Name $rel)", "# 素材 $mat のレシピ(スプレッドシートの「防具工房レシピ」タブ)。スロット10の型紙の部位(loot.equip_part)ごとに作る装備", '')
  foreach ($part in $workshopByMaterial[$mat].Keys) {
    $lines += "execute if data storage test: {loot:{equip_part:`"$part`"}} run return run function test:asset/equip/apply {id:`"$($workshopByMaterial[$mat][$part])`"}"
  }
  $outputs[$rel] = $lines
}

$rel = 'init\asset\rune\generated\runes.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)",
  '# ルーンの宣言(スプレッドシートの「アイテム」タブの種類「ルーン」)。asset.rune.<id> = {item, name, status:[{type,value}…]}。',
  '# 付与台(craft/equip_magic/)で装備の自動発動の枠に入れると、statusが枠に写され、常に能力を上げる。',
  '# asset.rune_ids は全種類のidの一覧(デバッグで配るときに使う)', '')
$outputs[$rel] = $lines + $runeDecls

$rel = 'init\asset\consumable\generated\consumables.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)",
  '# 消耗品の宣言(スプレッドシートの「アイテム」タブの種類「消耗品」)。asset.consumable.<id> = {item, name, every, effect:{kind, params}}。',
  '# 効果は test:consumable/use {id} が test:consumable/effect/<kind> にparamsを渡して実行する。',
  '# 付与台で装備の自動発動の枠に設定すると、イベントが every 回起きるごとに1個自動で使う。',
  '# asset.consumable_ids は全種類のidの一覧(デバッグで配るときに使う)', '')
$outputs[$rel] = $lines + $consumableDecls

$rel = 'init\asset\generated\stats.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)",
  '# ステータスの表(スプレッドシートの「ステータス」タブ)。test:init/set_table が呼ぶ。',
  '#   loot.table.substatus:   サブステータスの抽選表(抽選値が添字)。武器でも出るものが先(0..substatus_weapon_max)、',
  '#                           防具・アクセサリーは 0..substatus_armor_max を引く',
  '#   loot.table.stat_display: 説明文の表示(アイコン・名前・色・単位)',
  '#   loot.table.grow:         レベルアップ1回ぶんの伸び', '',
  "data modify storage test: loot.table.substatus set value [$((@($substatWeapon) + @($substatArmor)) -join ',')]",
  "data modify storage test: loot.table.substatus_weapon_max set value $($substatWeapon.Count - 1)",
  "data modify storage test: loot.table.substatus_armor_max set value $($substatWeapon.Count + $substatArmor.Count - 1)",
  "data modify storage test: loot.table.stat_display set value [$($statDisplay -join ',')]",
  "data modify storage test: loot.table.grow set value [$($statGrow -join ',')]")
$outputs[$rel] = $lines

$rel = 'init\asset\material\generated\materials.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)",
  "# 素材の宣言(スプレッドシートの「アイテム」タブの素材の種類)。asset.material.<id> = {item, model, name, role, data}。item は全素材 $CommonBaseItem、見た目は model(item_model)。",
  '# data はアイテムの custom_data.test に入る({material:{kind}} か、型紙なら {pattern:{part}})。作るのは test:item/material/build {id}', '')
$outputs[$rel] = $lines + $materialDecls

$rel = 'init\asset\enemy\generated\enemies.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)",
  '# 敵の宣言(スプレッドシートの「敵」「敵のギミック」タブ)。asset.enemy.<id> = {name?, stats, resist, data}。',
  '# stats は内部の値(×100済み)。出すのは test:asset/enemy/spawn {id, level}(test:asset/enemy/load が #enemy と storage test: enemy を作る)', '')
$outputs[$rel] = $lines + $enemyDecls

$rel = 'init\asset\enemy\generated\altars.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)",
  '# 祭壇の宣言(スプレッドシートの「祭壇」タブ)。asset.altar.<id> = {name, enemy, main:{id, name, n}, extra:[{id, lv}]}。',
  '# main の素材が n 個そろうと enemy を呼び、extra の素材は1個ごとにレベルを lv 上げる(test:altar/)。asset.altar_ids は全部のid', '')
$outputs[$rel] = $lines + $altarDecls

$rel = 'init\asset\job\generated\jobs.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)",
  '# 職業の宣言(スプレッドシートの「職業」「職業スキル」タブ)。asset.job.jobs に1職業ずつ足す。',
  '# スキルの効果は job/skill/handler/<kind> が params を受け取る', '')
$outputs[$rel] = $lines + $jobDecls

$rel = 'init\asset\magic\generated\elements.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)",
  '# 魔法の要素の一覧(スプレッドシートの「魔法の要素」タブ)。画面、組み立て、検証はすべてこの一覧を走査する。',
  '# タイプ(形・修飾・つなぎ)は asset.magic.types、効果は asset.magic.effects。列の意味は tools/datasheet/README.md', '',
  'data remove storage test: asset.magic.types', 'data remove storage test: asset.magic.effects')
$outputs[$rel] = $lines + $elementDecls

$rel = 'init\asset\magic\generated\values.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)",
  '# 魔法の要素の数値(スプレッドシートの「魔法の数値」タブ)。要素の一覧(init/asset/magic/generated/elements)に cost と params を足す。',
  '# test:asset/magic/run が params と cost を asset/magic/<folder>/<id> にマクロ引数として渡す', '')
$outputs[$rel] = $lines + $magicDecls

$rel = 'init\asset\magic\generated\combos.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)",
  '# 要素の組み合わせの表(スプレッドシートの「組み合わせ」タブ)。asset.magic.combos に1行ずつ足す。',
  '# クラフトの検証・魔法台の説明・実行時のディスパッチはすべて test:magic/combo/match でこの表を読む。',
  '#   require をすべて含み forbid を1つも含まない行が当たる(ほかの要素が増えても無効にならない)。',
  '#   当たる行が無い組み合わせは成立しない(魔法台は desc を使って理由を出す)', '',
  'data modify storage test: asset.magic.combos set value []')
$outputs[$rel] = $lines + $comboDecls

$rel = 'init\asset\action\generated\recipes.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)",
  '# 信頼済みの組み立て列(スプレッドシートの「魔法構成」タブ)。魔法台を介さずコード側(武器の核など)が使う',
  '# magic_recipe。asset.action.recipes.<id> = {build:[要素id…], settings:[{stage:{<上書き>}, cost?, link?:{params, cost?}}…]}',
  '# build は段ごとの要素(重ねがけ含む)とつなぎを順に並べたもの。settings は段の順(つなぎは直前の段のsettingsに入る)', '')
$outputs[$rel] = $lines + $actionDecls

$rel = 'init\asset\action\generated\materials.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)",
  '# 武器の改造の効果(スプレッドシートの「特殊素材効果」タブ)と特殊合成(「特殊合成」タブ)。毎回まるごと組み直す。',
  '# asset.action.materials = [{id, trigger, max?, …}, …]。trigger が right_click なら recipe と倍率、on_hit で buff を持つものは buff と growth、',
  '# ほかは on(ench.fx のきっかけ)と fx(レベルごとの中身)。特殊合成の結果も1件ずつ入っていて、武器の test.specials に同じ形で記録される。',
  '# asset.fusions = [{id, name, a, b, need, hint}, …]。a と b は武器の custom_data.test に含まれるはずの中身', '')
$outputs[$rel] = $lines + $materialEffectDecls

$rel = 'init\asset\buff\generated\values.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)",
  '# バフの数値(スプレッドシートの「バフの数値」タブ)。手書きの一覧(init/asset/buff/buffs)に duration・max_stacks・interval・params を足す。',
  '# params は内部の値(×100済み)で、関数の行(buff/on/<event>/<id>)がマクロ引数として受け取る',
  '# stack_lifetime は掛け直したときの時間の持ち方(independent / refresh_all)。',
  '# effects は「バフ効果」タブから作る効果の一覧(順番どおり)。test:buff/runtime が読む', '')
$outputs[$rel] = $lines + $buffDecls

# ステータスごとのスコア。手書きの一覧(init/scoreboard)に足していくと増えるばかりなので、
# ステータスの数に比例するものはここで作って init/scoreboard から呼ぶ
$rel = 'init\generated\stat_scores.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)",
  '# ステータスごとのスコア(init/scoreboard の test.status.base.<名前> の一覧から作る)。test:init/scoreboard が呼ぶ',
  '#   test.buff.m.<名前>     バフの乗率の合計(×10000。0なら加算だけの昔どおりの挙動)',
  '#   test.buff.flat.<名前>  純粋な固定値の行だけの合計(参照値 R。式の add も m の寄与も入らない)',
  '#   test.status.gear.<名前> 装備だけから作る取り分のキャッシュ(職業・レベルのボーナスは入れない。test:status/gear)',
  '# 大きな数のステータス(init/scoreboard で test.status.base.<名前>.hi / .lo のもの)は flat と gear も .hi / .lo の組。',
  '# asset.big_stat.<名前> と asset.big_add.<名前>_add がその印(装備の集計 test.equip.<名前>_add も組になる)', '')
foreach ($s in $BaseStats) {
  $lines += "scoreboard objectives add test.buff.m.$s dummy"
  if ($BigStats -contains $s) {
    $lines += "scoreboard objectives add test.buff.flat.$s.hi dummy"
    $lines += "scoreboard objectives add test.buff.flat.$s.lo dummy"
    $lines += "scoreboard objectives add test.status.gear.$s.hi dummy"
    $lines += "scoreboard objectives add test.status.gear.$s.lo dummy"
  } else {
    $lines += "scoreboard objectives add test.buff.flat.$s dummy"
    $lines += "scoreboard objectives add test.status.gear.$s dummy"
  }
}
$lines += ''
$lines += "data modify storage test: asset.big_stat set value {$(($BigStats | ForEach-Object { "$($_):1b" }) -join ',')}"
$lines += "data modify storage test: asset.big_add set value {$(($BigStats | ForEach-Object { "$($_)_add:1b" }) -join ',')}"
# 効果の式と層カーネルが回すステータスの一覧。test:buff/actor/ がこれを1件ずつ回して
# 受け身の取り分(passives)と参照値(refs)を作る
$lines += ''
$statsJson = ConvertTo-Json -InputObject @($BaseStats) -Compress
if (-not $statsJson.StartsWith('[')) { $statsJson = "[$statsJson]" }  # shortcut: PS5.1 unwraps a 1要素の配列。ステータスが1件だけの時のため
$lines += "data modify storage test: asset.buff.stats set value $statsJson"
$outputs[$rel] = $lines

$rel = 'init\asset\status\generated\base.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)",
  '# 初期の能力値(スプレッドシートの「プレイヤー初期値」タブ。内部の値)。',
  '# test:init/asset/status/vanilla(初めて入ったとき)と test:init/(/reload のとき今いるプレイヤー全員)が呼ぶ',
  '# @context プレイヤー', '')
$outputs[$rel] = $lines + $baseLines

$rel = 'init\asset\status\generated\growth.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)",
  '# プレイヤーレベルによる共通の成長(スプレッドシートの「プレイヤー初期値」タブの「レベル成長」。内部の値)。',
  '# asset.level_growth.<stat> = 1レベルごとの加算量。test:status/level_bonus が ×max(レベル−1, 0) して test.level_bonus.<stat> にする', '',
  "data modify storage test: asset.level_growth set value {$($growthPairs -join ',')}")
$outputs[$rel] = $lines

$rel = 'init\asset\enchant\generated\enchants.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)",
  '# エンチャント(スプレッドシートの「エンチャント」タブ)。asset.enchant.<id> = {id, name, target, weight, max, kind, params}。',
  '# asset.enchant_pool.<weapon|magic> = [{id, upto}] は重みの累計(1〜asset.enchant_total.<…> の目で、upto 以下の最初の行が出る)', '')
$lines += "data modify storage test: asset.enchant_pool set value {weapon:[$($enchantPool.weapon -join ',')],magic:[$($enchantPool.magic -join ',')]}"
$lines += "data modify storage test: asset.enchant_total set value {weapon:$($enchantTotal.weapon),magic:$($enchantTotal.magic)}"
$outputs[$rel] = $lines + $enchantDecls

$rel = 'init\asset\generated\config.mcfunction'
$cfgSnbt = @($constCfg.Keys | ForEach-Object { "$($_):$($constCfg[$_])" }) -join ','
$lines = @($Header, "#> $(Fn-Name $rel)",
  '# 定数(スプレッドシートの「定数」タブ)。asset.config.<キー>',
  '#   turn_time: 手番の制限時間(秒) / turn_warn: 予告を出す残り時間(秒) / enemy_delay: 敵が行動するまで(tick) / accessory_limit: 効くアクセサリーの数 / machine_fuel_max: 機械に蓄えられる燃料(回数)',
  '#   factory_plot_size / factory_plot_spacing: 工場の区画の大きさと間隔 / factory_floor_y / factory_top_y: 区画の床と建築できる一番上 /',
  '#   factory_return_x/y/z: 工場から戻る場所が記録されていないときの test:action の座標 /',
  '#   magic_fan_angle: 複数発射が広がる扇の角度(度。全体の幅) / magic_root_limit: キャスト1回につき子ステージが合計で使える発動回数の上限 /',
  '#   magic_root_max_alive: 発動ルートの子ステージが同時に存在できる持続物の数の上限(一定間隔・ビームの着弾など、繰り返す魔法すべてで共通) /',
  '#   enchant_material / enchant_material_count / enchant_xp_levels: エンチャント1回の費用(素材・個数・バニラの経験値レベル) /',
  '#   enchant_count_1〜3: エンチャントが1〜3個付く重み / fuse_xp_levels: 鍛冶台の合成1回に使うバニラの経験値レベル /',
  '#   altar_radius: 祭壇の円の半径(ブロック) / altar_leave: test:action で近くに誰もいない祭壇の敵が消えるまで(秒)',
  '#   aspect_start: 初めて入った人に配る基本の相の数(種類ごと)', '',
  "data modify storage test: asset.config set value {$cfgSnbt}")
$outputs[$rel] = $lines

$rel = 'init\asset\ore\generated\ores.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)",
  "# 原石の種類(スプレッドシートの「アイテム」タブの種類「原石」)。asset.ore.<id> = {item, model, name}。item は全種類 $CommonBaseItem(バニラの仕組みで使われないもの)、",
  '# 見た目は model(item_model)で変える。作るのは test:item/ore/build {id, rare, stage}。',
  '# asset.ore_ids は全種類のidの一覧(デバッグで配るときに使う)', '')
$outputs[$rel] = $lines + $oreDecls

$rel = 'init\asset\mine\generated\mines.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)",
  '# 鉱山(スプレッドシートの「鉱山」タブ)。asset.mine.<id> = {name, area:{x1,y1,z1,dx,dy,dz}(小さい方の角とセレクターの幅),',
  '#   entrance:{x,y,z}, interval(秒)}。中で掘れるものは、範囲の中に置いた鉱脈のアマスタ(tag=mine_vein)が決める。',
  '# asset.mine_ids は全鉱山のidの一覧(test:mine/tick_second が毎秒見回る)', '')
$outputs[$rel] = $lines + $mineDecls

$rel = 'init\asset\mine\generated\veins.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)",
  '# 鉱脈(スプレッドシートの「鉱脈」タブ)。asset.vein.<id> = {block, ore, rank, weights:[{rare,weight}], weight_total, structure}。',
  '# 鉱山をリセットすると、範囲の中の鉱脈のアマスタ(data.vein)の位置に structure を置き直す(test:mine/place_vein)。',
  '# 鉱石ブロック(block)を掘ると、鉱脈のidを持つ目印が落ちる(生成したブロックのルートテーブル)。asset.vein_ids は全鉱脈のid', '')
$outputs[$rel] = $lines + $veinDecls

$rel = 'init\asset\pickaxe\generated\pickaxes.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)",
  '# ツルハシ(スプレッドシートの「道具」タブの種類「pickaxe」)。asset.pickaxe.<id> = {item, name, rank, speed, blocks}。',
  '# blocks は必要ランクがこのランク以下の鉱脈の鉱石ブロック(生成時に計算)。作るのは test:item/pickaxe/build {id}', '')
$outputs[$rel] = $lines + $pickaxeDecls

$rel = 'init\asset\refine\generated\refine.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)",
  '# 機械で原石を加工した結果(スプレッドシートの「精錬の主産物」「精錬の副産物」「前処理の副産物」タブ)。',
  '#   asset.refine.<原石> = {main:[{material, weight, weight_rare, count, count_stage}], by:[{material, chance, chance_rare, chance_stage, count}]}',
  '#     main は精錬炉で必ず1つ重みで選ぶ(重み = weight + weight_rare × (レア度−1)、個数 = count + count_stage × 段階)。',
  '#     by は行ごとに確率(%) = chance + chance_rare × (レア度−1) + chance_stage × 段階 で出る',
  '#   asset.pre_by.<前処理の機械>.<原石> = [{material, chance, chance_rare, count}]: 前処理の副産物(確率 = chance + chance_rare × (レア度−1))', '')
$outputs[$rel] = $lines + $refineDecls

$rel = 'init\asset\refine\generated\processes.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)",
  '# 機械の加工(スプレッドシートの「加工」タブ)。',
  '#   asset.process.<機械> = [{id, in:[{pred, n}], fluid:{id, n}?, time, out:[{material, count}], by:[{material, chance, chance_rare, count}], fluid_out:{id, n}?}](上の行が先)',
  '#   asset.process_in.<機械>."<素材のid か minecraft:アイテム>" = 1b: 搬入口に残すもの(セルを含む)',
  '#   asset.process_fluid.<機械> = {in, out}: 使う液体と作る液体 [{id, name, cell, pred}]。動かすのは test:machine/process/ と test:machine/fluid/', '')
$outputs[$rel] = $lines + $processDecls

$rel = 'init\asset\refine\generated\fuels.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)",
  '# 機械の燃料(スプレッドシートの「燃料」タブ)。asset.fuel."<アイテムid>" = {count}(1個で何回処理できるか)。',
  '# アイテムのidだけで判定する(custom_data は見ない)', '')
$outputs[$rel] = $lines + $fuelDecls

$rel = 'init\asset\machine\generated\casings.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)",
  '# 機械の筐体(スプレッドシートの「筐体」タブ)。asset.casing.<id> = {block, name, speed, by_bonus, fuel_use}。',
  '#   speed: 1秒の進み(%) / by_bonus: 副産物の確率に足す値(%) / fuel_use: 1回の処理で使う燃料(%。100で1回分)',
  '# 筐体のアイテムは asset.machine_item.casing_<id>(test:item/machine/build で作る)。test:init/asset/machine が呼ぶ', '')
$outputs[$rel] = $lines + $casingDecls

$rel = 'init\asset\gather\generated\gather.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)",
  '# 採取(スプレッドシートの「採取物」「採取ポイント」タブと、「ドロップ」「道具」タブの採取の行)。',
  '#   asset.gather.<id> = {name, block, after, tool, respawn(秒), drops:[{material, rank, chance, chance_rank, min, max}]}',
  '#   asset.gather_tool.<id> = {item, model, name, kind, rank}', '')
$outputs[$rel] = $lines + $gatherDecls

$rel = 'init\asset\fish\generated\fish.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)",
  '# 釣り(スプレッドシートの「釣り場」タブと、「ドロップ」タブの種類「釣り」)。asset.fish_pool.<id> = {entries:[{material, weight, min, max}], total}。',
  '# asset.fishing_spots は釣り場の行(上ほど優先。デバッグの表示用。釣れる目印はルートテーブル gameplay/fishing が決める)', '')
$outputs[$rel] = $lines + $fishDecls

$rel = 'init\asset\crop\generated\crops.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)",
  '# 普通の作物のドロップ(スプレッドシートの「ドロップ」タブの種類「作物」)。asset.crop.<作物> = {drops:[{item, min, max}]}。',
  '# 育ちきった作物の目印(crop_token)を、test:crop/token/convert が行ごとに rng/roll で個数を決めて、バニラのアイテムにする', '')
$outputs[$rel] = $lines + $cropDecls

$rel = 'init\asset\crop\generated\magic_crops.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)",
  '# 魔法作物(スプレッドシートの「魔法作物」タブ)。asset.magic_crop.<id> = {name, seed_item, seed_model, block, ages, last, step, essence, min, max, seed_chance}。',
  '# ages[段階] = 見た目の age、last = 育ちきった段階、step = 1段階の tick。植える・育てる・収穫は test:farm/', '')
$outputs[$rel] = $lines + $magicCropDecls

$rel = 'init\asset\research\generated\aspects.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)",
  '# 相(スプレッドシートの「相」「分解」タブ)。asset.aspects = [{id, label, color, mix?}]、asset.aspect_mix."<a>+<b>" = 混ぜてできる相、',
  '# asset.aspect_item."<m:素材 / o:原石 / v:アイテム>" = 1個を分解して取れる相。量は人ごとの得点 test.aspect.<id>(test:aspect/)', '',
  'data modify storage test: asset.aspects set value []', 'data modify storage test: asset.aspect_mix set value {}', 'data modify storage test: asset.aspect_item set value {}')
$outputs[$rel] = $lines + $aspectDecls

$rel = 'init\asset\research\generated\research.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)",
  '# 研究(スプレッドシートの「観測」「研究」タブ)。asset.scan.<id> / asset.scan_ids / asset.scan_{entity,block,item}(調べるときの照合用)、',
  '# asset.research.<id> / asset.research_ids。調べるのは test:research/scan/、研究はメニューの Dialog(test:research/ui/)', '')
$outputs[$rel] = $lines + $researchDecls

$rel = 'init\asset\menu\generated\menu.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)",
  '# メニューのボタン(スプレッドシートの「メニュー」タブ)。asset.menu[n-1] = {fn}: n 番目のボタン(/trigger test.ui.dialog set n)で呼ぶ関数。',
  '# ボタンの名前と説明は data/test/dialog/menu.json(同じタブから毎回まるごと書き直す)', '')
$menuFns = @($menuButtons | ForEach-Object { '{fn:"' + $_.fn + '"}' }) -join ','
$outputs[$rel] = $lines + @("data modify storage test: asset.menu set value [$menuFns]")

$rel = 'init\asset\recipe\generated\recipes.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)",
  '# カスタムクラフターのレシピ(スプレッドシートの「レシピ」タブ)。asset.recipe.<id> = {id, name, shape_text, mat_text, out:{kind,id,count}, pred, locked?, inputs}、',
  '# asset.recipe_index."<9マスのキー>" = {recipe, need:[9マスの必要数]}(形を3×3の置ける位置すべてに置いたもの)。作るのは test:craft/custom/', '')
$outputs[$rel] = $lines + $recipeDecls

$rel = 'init\asset\recipe\generated\howto.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)",
  '# メニューの「作り方」の画面(レシピ・加工・精錬・ドロップ・店・工房のタブから作る)。asset.howto = {cats:[{id, label}], list:{<分類>:[{k, label}]}, page:{<k>:{title, lines}}}。',
  '# k は <種類>_<id>。画面は test:howto/ui/', '')
$outputs[$rel] = $lines + $howtoDecls

$rel = 'init\asset\npc\generated\npcs.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)", '# NPC(スプレッドシートの「NPC」タブ)。asset.npc.<id> = {id, name, kind, body, x, y, z, yaw, role, shop, counter?, entry?}。置くのは test:npc/place/', '')
$outputs[$rel] = $lines + $npcDecls

$rel = 'init\asset\quest\generated\quests.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)", '# クエスト(スプレッドシートの「クエスト」「クエストの段階」タブ)。asset.quest.<id> = {id, name, main, desc, last, reward?, stages:{s<段階>:{goal, count, desc}}}。進めるのは test:quest/', '')
$outputs[$rel] = $lines + $questDecls

$rel = 'init\asset\shop\generated\shops.mcfunction'
$lines = @($Header, "#> $(Fn-Name $rel)", '# 店(スプレッドシートの「店」タブ)。asset.shop.<店> = {items:[{kind, id, count, buy, sell}]}(買えない・売れないものは -1)。画面は test:npc/cart/shop/', '')
$outputs[$rel] = $lines + $shopDecls

# 条件・処理・会話のノード・クエストのフックなど、データの中身から作る関数(上の各節が $genFns に入れたもの)
foreach ($gk in $genFns.Keys) { $outputs[$gk] = @($Header, "#> $(Fn-Name $gk)") + $genFns[$gk] }

# IMP-Doc の呼び出し元(フォルダごと)。手書きの関数のものは tools/impdoc/impdoc.cjs が書く
function Get-ImpAccess([string]$rel) {
  $r = $rel -replace '\\', '/'
  if ($r -like 'craft/equip/recipe/*') { return @('# @within function test:craft/equip/recipe') }
  if ($r -like 'craft/weapon/forge/recipe/*') { return @('# @within function test:craft/weapon/forge/recipe') }
  if ($r -like 'init/*') { return @('# @within function test:init/**') }
  if ($r -like 'job/advancement/*') { return @('# @within', '#   function test:init/**', '#   function test:job/**', '#   function test:load', '#   function test:tick') }
  if ($r -like 'npc/*' -or $r -like 'shop/*' -or $r -like 'quest/generated/npc/*') { return @('# @within function test:npc/**') }
  if ($r -like 'quest/*') { return @('# @within', '#   function test:battle/reward/grant', '#   function test:tick') }
  if ($r -like 'talk/*') { return @('# @within', '#   function test:npc/**', '#   function test:quest/**', '#   function test:talk/**') }
  return @('# @public')
}

# IMP-Doc の形にする: 先頭行を #> の見出しにし、最初のコメントのまとまりの後ろに呼び出し元を足す
function Format-ImpDoc([string]$rel, $lines) {
  $lines = @($lines)
  if ($lines.Count -lt 2 -or $lines[0] -ne $Header -or "$($lines[1])" -notlike '#> *') { return $lines }
  $i = 2
  while ($i -lt $lines.Count -and "$($lines[$i])".StartsWith('#')) { $i++ }
  $doc = @($lines[1], $Header)
  if ($i -gt 2) { $doc += $lines[2..($i - 1)] }
  $doc += Get-ImpAccess $rel
  if ($i -lt $lines.Count) { $doc += $lines[$i..($lines.Count - 1)] }
  return $doc
}

foreach ($id in $enemyMoves.Keys) {
  $m = $enemyMoves[$id]; $rel = "battle\enemy_ai\gimmick\$id.mcfunction"
  $who = if ($m.target -eq 'all') { '全員' } else { '乱数で選んだ1人' }
  $strike = "`$function test:battle/enemy_ai/part/strike {element:`"`$(element)`",power:`$(power),target:`"$($m.target)`",label:`"$(Esc $m.label)`""
  $lines = @($Header, "#> $(Fn-Name $rel)", "# $($m.label): $($who)にその属性で攻撃力 × power% の攻撃(会心なし)$(if ($m.buff) { '。当たった相手に buff を stacks 段付ける' })。「敵の技」タブの行", '# @context 手番の敵', '# @input')
  if ($m.buff) {
    $lines += @('#   macro {element, power, buff, stacks}', '#       属性・威力(攻撃力の何%)・付けるバフ・段数', '',
      '# damage/ の中で装備の効果が buff_work.pending を使うことがあるので、付けるものは別の場所に置く',
      '$data modify storage test: enemy_ai_work.hit_buff set value [{id:"$(buff)",stacks:$(stacks)}]', 'function test:buff/from/live', "$strike,fn:`"strike_buff_hit`"}", 'function test:buff/from/end')
  } else { $lines += @('#   macro {element, power}', '#       属性・威力(攻撃力の何%)', '', "$strike,fn:`"magic_hit`"}") }
  $outputs[$rel] = $lines + @('', 'function test:battle/turn_end')
}

# 管理しているフォルダから、今回作らない古い生成ファイル(見出し付きのものだけ)を消す
$managedDirs = @('init\generated', 'init\asset\generated', 'init\asset\equip\generated', 'craft\weapon\forge\recipe', 'craft\equip\recipe', 'init\asset\rune\generated', 'init\asset\consumable\generated',
  'init\asset\material\generated', 'init\asset\enemy\generated', 'init\asset\job\generated', 'init\asset\magic\generated', 'init\asset\action\generated', 'init\asset\buff\generated', 'init\asset\status\generated',
  'init\asset\ore\generated', 'init\asset\mine\generated', 'init\asset\pickaxe\generated', 'init\asset\refine\generated', 'init\asset\machine\generated', 'init\asset\gather\generated', 'init\asset\fish\generated', 'init\asset\crop\generated',
  'init\asset\research\generated', 'init\asset\menu\generated', 'init\asset\recipe\generated', 'talk\generated\cond', 'talk\generated\act',
  'init\asset\npc\generated', 'talk\generated\node', 'npc\generated\entry',
  'init\asset\quest\generated', 'quest\generated', 'quest\generated\npc', 'init\asset\shop\generated', 'shop\generated\sell', 'init\asset\enchant\generated', 'battle\enemy_ai\gimmick')
$removed = @()
foreach ($d in $managedDirs) {
  $dir = Join-Path $fnRoot $d
  if (-not (Test-Path $dir)) { continue }
  foreach ($f in Get-ChildItem $dir -Filter *.mcfunction) {
    $relPath = "$d\$($f.Name)"
    if ($outputs.Contains($relPath)) { continue }
    $firstLines = @([IO.File]::ReadAllLines($f.FullName, [Text.Encoding]::UTF8) | Select-Object -First 2)
    if ($firstLines -contains $Header) { Remove-Item $f.FullName; $removed += $relPath }
  }
}

foreach ($relPath in $outputs.Keys) {
  $path = Join-Path $fnRoot $relPath
  $dir = Split-Path $path -Parent
  if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir | Out-Null }
  [IO.File]::WriteAllText($path, (((Format-ImpDoc $relPath $outputs[$relPath]) -join "`n") + "`n"), $utf8)
}

# 鉱石ブロックのルートテーブル(JSON)。JSONには見出しを書けないので、古いファイルの掃除はしない
# (鉱山を消したり鉱石ブロックを変えたりしたときは、古いJSONを手で消す)
$dataMcRoot = Join-Path $repoRoot 'data\minecraft'
foreach ($relPath in $blockLoot.Keys) {
  $path = Join-Path $dataMcRoot $relPath
  $dir = Split-Path $path -Parent
  if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir | Out-Null }
  [IO.File]::WriteAllText($path, $blockLoot[$relPath], $utf8)
}

# 全鉱脈の鉱石ブロックのタグ(#test:mine_ores)。mine/rescue が、リセットで戻った鉱石に埋まった人を探すのに使う。
# 鉱脈が無くても空のタグを書く。毎回まるごと書き直すので、鉱脈を消しても古い内容は残らない(手で消す必要は無い)
$mineOresPath = Join-Path $repoRoot 'data\test\tags\block\mine_ores.json'
$oreBlockLines = @($veins.Values | ForEach-Object { "    `"minecraft:$($_.block)`"" })
$mineOresJson = if ($oreBlockLines.Count -gt 0) { "{`n  `"values`": [`n$($oreBlockLines -join ",`n")`n  ]`n}`n" } else { "{`n  `"values`": []`n}`n" }
$mineOresDir = Split-Path $mineOresPath -Parent
if (-not (Test-Path $mineOresDir)) { New-Item -ItemType Directory -Path $mineOresDir | Out-Null }
[IO.File]::WriteAllText($mineOresPath, $mineOresJson, $utf8)

# メニューの Dialog(data/test/dialog/menu.json)。G キー(#minecraft:quick_actions)とポーズ画面から開く。毎回まるごと書き直す
$menuActions = @(for ($i = 0; $i -lt $menuButtons.Count; $i++) {
  $b = $menuButtons[$i]
  $tip = if ($b.desc -ne '') { ", `"tooltip`": {`"text`": $(Json-Str $b.desc)}" } else { '' }
  "    {`"label`": {`"text`": $(Json-Str $b.label)}$tip, `"action`": {`"type`": `"minecraft:run_command`", `"command`": `"/trigger test.ui.dialog set $($i + 1)`"}}"
})
$menuActionsText = $menuActions -join ("," + [char]10)
$menuJson = "{`n  `"type`": `"minecraft:multi_action`",`n  `"title`": {`"text`": `"メニュー`"},`n  `"external_title`": {`"text`": `"メニュー`"},`n  `"pause`": false,`n  `"columns`": 2,`n  `"actions`": [`n$menuActionsText`n  ],`n  `"exit_action`": {`"label`": {`"text`": `"閉じる`"}}`n}`n"
[IO.File]::WriteAllText((Join-Path $repoRoot 'data\test\dialog\menu.json'), $menuJson, $utf8)

# 全筐体のブロックのタグ(#test:machine_casings)。機械の形の判定・置ける場所・レンチで壊せるものに使う。毎回まるごと書き直す
$casingsTagPath = Join-Path $repoRoot 'data\test\tags\block\machine_casings.json'
$casingLines = @($casings.Values | ForEach-Object { "    `"minecraft:$($_.block)`"" })
[IO.File]::WriteAllText($casingsTagPath, "{`n  `"values`": [`n$($casingLines -join ",`n")`n  ]`n}`n", $utf8)

# 職業スキルのツリー表示(data/test/advancement/job_tree/)。所有権マニフェスト(tools/datasheet/generated/job_advancements.json)が
# 前回持っていて今回の出力に無いファイルだけを消す(持っていないファイル・他のアドバンスメントの名前空間には触れない。フォルダのまるごと削除はしない)
foreach ($relPath in $advFiles.Keys) {
  $path = Join-Path $repoRoot ($relPath -replace '/', '\')
  $dir = Split-Path $path -Parent
  if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir | Out-Null }
  [IO.File]::WriteAllText($path, $advFiles[$relPath], $utf8)
}
foreach ($old in $oldAdvManifest) {
  if ($advFiles.Contains($old)) { continue }
  $path = Join-Path $repoRoot ($old -replace '/', '\')
  if (Test-Path -LiteralPath $path -PathType Leaf) { Remove-Item -LiteralPath $path }
}
$advManifestDir = Split-Path $advManifestPath -Parent
if (-not (Test-Path $advManifestDir)) { New-Item -ItemType Directory -Path $advManifestDir | Out-Null }
$advManifestEntries = @($advFiles.Keys | ForEach-Object { "  $(Json-Str $_)" })
$advManifestJson = if ($advManifestEntries.Count -gt 0) { "[`n$($advManifestEntries -join ",`n")`n]`n" } else { "[]`n" }
[IO.File]::WriteAllText($advManifestPath, $advManifestJson, $utf8)

Write-Host "生成しました($($outputs.Count + $blockLoot.Count + 3) ファイル)。ゲーム内で /reload してください(ルートテーブルやタグを変えたときはワールドの読み直し)。" -ForegroundColor Green
foreach ($relPath in $outputs.Keys) { Write-Host "  data/test/function/$($relPath -replace '\\','/')" }
if ($blockLoot.Count -gt 0) { Write-Host '  筐体と鉱石ブロックのルートテーブル(古いものは自動で消さないので、筐体や鉱脈を消したときは手で消す):' }
foreach ($relPath in $blockLoot.Keys) { Write-Host "  data/minecraft/$($relPath -replace '\\','/')" }
Write-Host '  ブロックのタグとメニュー(毎回まるごと書き直す):'
Write-Host '  data/test/tags/block/mine_ores.json'
Write-Host '  data/test/tags/block/machine_casings.json'
Write-Host '  data/test/dialog/menu.json'
foreach ($relPath in $removed) { Write-Host "  (削除) data/test/function/$($relPath -replace '\\','/')" -ForegroundColor Yellow }
