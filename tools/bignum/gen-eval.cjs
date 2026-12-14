// buff/eval(バフの式の核)を書き出す。ref・flat・max に大きな数 {hi,lo} も渡せる版。
//   node tools/bignum/gen-eval.cjs
// 桁ごとの掛け算は展開して書くので、手で直さずこの道具を直して流し直す。split と propagate は手書きのまま(ここでは書かない)。
// 書いたあと tools/impdoc/impdoc.cjs を流して @within を入れる。
'use strict';
const fs = require('fs'), path = require('path'), cp = require('child_process');
const ROOT = path.resolve(__dirname, '..', '..');
const dir = path.join(ROOT, 'data', 'test', 'function', 'buff', 'eval');
const ID = 'test:buff/eval';
const W = 'test.buff.work';
const S = (h) => `#be_${h} ${W}`;
const seq = (n, f) => Array.from({ length: n }, (_, i) => f(i)).join('\n');
const files = {};

files.evaluate = `#> ${ID}/evaluate
# 公開エントリ。行ルール(0クランプ・max・sign)を適用するモードで共通本体を呼ぶ
scoreboard players set #be_signed ${W} 0
function ${ID}/run
`;

files.signed = `#> ${ID}/signed
# 内部専用エントリ。符号付き係数、行キャップなし、0クランプなしで共通本体を呼ぶ(layersが利用)
scoreboard players set #be_signed ${W} 1
function ${ID}/run
`;

files.run = `#> ${ID}/run
# evaluateとsignedの共通本体。#be_signedで公開/内部の挙動差(sign・maxの無視)を切り替える。
# ref・flat・max は int でも大きな数 {hi,lo}(値 = hi×10000+lo)でも良い。
# 結果は arg.big:1b なら {ok,hi,lo}、無ければ {ok,value}

scoreboard players set ${S('100')} 100
scoreboard players set ${S('neg1')} -1
scoreboard players set ${S('err')} 0
${seq(13, i => `scoreboard players set ${S('a' + i)} 0`)}

data modify storage test: buff_eval.work set value {terms:[],refs:{}}
execute if data storage test: buff_eval.arg.terms run data modify storage test: buff_eval.work.terms set from storage test: buff_eval.arg.terms
execute if data storage test: buff_eval.arg.refs run data modify storage test: buff_eval.work.refs set from storage test: buff_eval.arg.refs

scoreboard players set ${S('big')} 0
execute if data storage test: buff_eval.arg{big:1b} run scoreboard players set ${S('big')} 1

# data get は複合に対して要素数を返すので、.hi の有無で int と {hi,lo} を読み分ける
scoreboard players set ${S('flat_l')} 0
execute store result score ${S('flat')} run data get storage test: buff_eval.arg.flat
execute if data storage test: buff_eval.arg.flat.hi store result score ${S('flat')} run data get storage test: buff_eval.arg.flat.hi
execute if data storage test: buff_eval.arg.flat.hi store result score ${S('flat_l')} run data get storage test: buff_eval.arg.flat.lo
scoreboard players set ${S('flat_big')} 0
execute if data storage test: buff_eval.arg.flat.hi run scoreboard players set ${S('flat_big')} 1

scoreboard players set ${S('sign')} 1
execute if score ${S('signed')} matches 0 if data storage test: buff_eval.arg.sign store result score ${S('sign')} run data get storage test: buff_eval.arg.sign

scoreboard players set ${S('has_max')} 0
scoreboard players set ${S('max_big')} 0
scoreboard players set ${S('max_l')} 0
execute if score ${S('signed')} matches 0 if data storage test: buff_eval.arg.max run scoreboard players set ${S('has_max')} 1
execute if score ${S('has_max')} matches 1 store result score ${S('max')} run data get storage test: buff_eval.arg.max
execute if score ${S('has_max')} matches 1 if data storage test: buff_eval.arg.max.hi run scoreboard players set ${S('max_big')} 1
execute if score ${S('max_big')} matches 1 store result score ${S('max')} run data get storage test: buff_eval.arg.max.hi
execute if score ${S('max_big')} matches 1 store result score ${S('max_l')} run data get storage test: buff_eval.arg.max.lo

# 項が無ければ加算器は全桁0のままなので、flatだけでfinishへ直行して良い
execute unless data storage test: buff_eval.work.terms[0] run return run function ${ID}/finish

function ${ID}/term_loop

execute unless score ${S('err')} matches 1 run function ${ID}/finish
execute if score ${S('err')} matches 1 run data modify storage test: buff_eval.result set value {ok:0b,error:"missing_reference"}
execute if score ${S('err')} matches 1 run data remove storage test: buff_eval.work
`;

files.term_loop = `#> ${ID}/term_loop
# work.termsを先頭から1件ずつ消費する(ledger/fold_loopと同じ消費ループの型)

execute unless data storage test: buff_eval.work.terms[0] run return 0

data modify storage test: buff_eval.work.t set from storage test: buff_eval.work.terms[0]
data remove storage test: buff_eval.work.terms[0]

function ${ID}/term_one with storage test: buff_eval.work.t

function ${ID}/term_loop
`;

// split の桁 d0..d4 は大きさなので、符号 #be_s が -1 のときだけ桁に符号を乗せる
const sgn = (p, n) => seq(n, i => `execute if score ${S('s')} matches -1 run scoreboard players operation ${S(p + i)} *= ${S('s')}`);
const copyD = (p, off) => seq(5, i => `scoreboard players operation ${S(p + (i + off))} = ${S('d' + i)}`);

files.term_one = `#> ${ID}/term_one
# data getの失敗は本物の0と区別できないため、refsの存在を先に見る。無ければ#be_errを立てて抜ける
# @input
#   macro {stat, percent}
$execute unless data storage test: buff_eval.work.refs.$(stat) run scoreboard players set ${S('err')} 1
$execute unless data storage test: buff_eval.work.refs.$(stat) run return 0

# 積が0の項は加算器に何も足さないので省く。missing_referenceを落とさないため、この短絡は上の存在チェックより後ろに置く
$scoreboard players set ${S('t')} $(percent)
execute if score ${S('t')} matches 0 run return 0

$execute store result score ${S('v')} run data get storage test: buff_eval.work.refs.$(stat)
$execute if data storage test: buff_eval.work.refs.$(stat).hi run return run function ${ID}/term_big with storage test: buff_eval.work.t
execute if score ${S('v')} matches 0 run return 0

# int の ref は100進の5桁 r0..r4(符号付き)。r5・r6 は {hi,lo} のときだけ使う
function ${ID}/split
${sgn('d', 5)}
${copyD('r', 0)}
scoreboard players set ${S('r5')} 0
scoreboard players set ${S('r6')} 0
function ${ID}/term_mul with storage test: buff_eval.work.t
`;

files.term_big = `#> ${ID}/term_big
# {hi,lo} の ref を100進の7桁 r0..r6 にする。lo は 0〜9999 で符号を持たないので2桁そのまま、hi は符号付きで r2..r6
# @input
#   macro {stat}
$execute store result score ${S('v')} run data get storage test: buff_eval.work.refs.$(stat).hi
$execute store result score ${S('l')} run data get storage test: buff_eval.work.refs.$(stat).lo
execute if score ${S('v')} matches 0 if score ${S('l')} matches 0 run return 0

scoreboard players operation ${S('r0')} = ${S('l')}
scoreboard players operation ${S('r0')} %= ${S('100')}
scoreboard players operation ${S('r1')} = ${S('l')}
scoreboard players operation ${S('r1')} /= ${S('100')}
function ${ID}/split
${sgn('d', 5)}
${copyD('r', 2)}
function ${ID}/term_mul with storage test: buff_eval.work.t
`;

files.term_mul = `#> ${ID}/term_mul
# percent(32bit)を桁に分け、0でない桁だけ r0..r6 と掛けて加算器へ足す(percent 10000 は1桁だけ)
# @input
#   macro {percent}
$scoreboard players set ${S('v')} $(percent)
function ${ID}/split
${sgn('d', 5)}
${seq(5, j => `execute unless score ${S('d' + j)} matches 0 run function ${ID}/mul${j}`)}
`;

for (let j = 0; j < 5; j++) {
  files['mul' + j] = `#> ${ID}/mul${j}
# a(i+${j}) += r(i) × d${j}(percent の${j}桁目)。意図的に展開して書く
${seq(7, i => [
    `scoreboard players operation ${S('t')} = ${S('r' + i)}`,
    `scoreboard players operation ${S('t')} *= ${S('d' + j)}`,
    `scoreboard players operation ${S('a' + (i + j))} += ${S('t')}`].join('\n'))}
`;
}

files.digits = `#> ${ID}/digits
# 値を符号付きの100進7桁 #be_g0..g6 にする。#be_vb が 0 なら int の #be_v、1 なら hi=#be_v lo=#be_l
function ${ID}/split
${sgn('d', 5)}
${seq(5, i => `execute if score ${S('vb')} matches 0 run scoreboard players operation ${S('g' + i)} = ${S('d' + i)}`)}
execute if score ${S('vb')} matches 0 run scoreboard players set ${S('g5')} 0
execute if score ${S('vb')} matches 0 run scoreboard players set ${S('g6')} 0
execute if score ${S('vb')} matches 0 run return 0
scoreboard players operation ${S('g0')} = ${S('l')}
scoreboard players operation ${S('g0')} %= ${S('100')}
scoreboard players operation ${S('g1')} = ${S('l')}
scoreboard players operation ${S('g1')} /= ${S('100')}
${copyD('g', 2)}
`;

files.add_flat = `#> ${ID}/add_flat
# flat の桁 #be_g0..g6 を a2..a8 へ足す(flat×10000 なので2桁ずらす)
${seq(7, i => `scoreboard players operation ${S('a' + (i + 2))} += ${S('g' + i)}`)}
`;

const cmpCopy = (from, to) => seq(11, i => `scoreboard players operation ${S(to + (i + 2))} = ${S(from + (i + 2))}`);
files.cmp_bound = `#> ${ID}/cmp_bound
# a2..a12(大きさ)とc0..c6(境界の桁)を非破壊で比較する。差を取って繰り上げ処理に通し、
# 最上位桁が負なら「以下」、0以上かつどれかの桁が非0なら「真に超える」(#be_gt=1)

${cmpCopy('a', 'b')}

${seq(7, i => `scoreboard players operation ${S('a' + (i + 2))} -= ${S('c' + i)}`)}

function ${ID}/propagate

scoreboard players set ${S('nz')} 0
${seq(11, i => `execute unless score ${S('a' + (i + 2))} matches 0 run scoreboard players set ${S('nz')} 1`)}

scoreboard players set ${S('gt')} 0
execute if score ${S('a12')} matches 0.. if score ${S('nz')} matches 1 run scoreboard players set ${S('gt')} 1

${cmpCopy('b', 'a')}
`;

const flip = (cmd) => `execute if score ${S('flip')} matches 1 run ${cmd}`;
files.finish = `#> ${ID}/finish
# flatの加算から確定値の書き出しまで。resultはここで一度だけ書く

# flatは生の値のまま加えると桁あふれの恐れがあるため、桁に分けてa2..a8(除算前の列)へ足す
scoreboard players operation ${S('v')} = ${S('flat')}
scoreboard players operation ${S('l')} = ${S('flat_l')}
scoreboard players operation ${S('vb')} = ${S('flat_big')}
execute unless score ${S('v')} matches 0 run function ${ID}/digits
execute if score ${S('v')} matches 0 unless score ${S('l')} matches 0 run function ${ID}/digits
execute unless score ${S('v')} matches 0 run function ${ID}/add_flat
execute if score ${S('v')} matches 0 unless score ${S('l')} matches 0 run function ${ID}/add_flat

function ${ID}/propagate

# 10000で割るのは下2桁(a0,a1)を捨てるのと同じ。余りは非負なので残りはそのままfloor(.../10000)
scoreboard players set ${S('a0')} 0
scoreboard players set ${S('a1')} 0

# a12が負なら小計全体が負。参照ごとではなく小計全体を0にクランプする(個々のrefは負のままでよい)
execute if score ${S('signed')} matches 0 if score ${S('a12')} matches ..-1 if score ${S('big')} matches 0 run data modify storage test: buff_eval.result set value {ok:1b,value:0}
execute if score ${S('signed')} matches 0 if score ${S('a12')} matches ..-1 if score ${S('big')} matches 1 run data modify storage test: buff_eval.result set value {ok:1b,hi:0,lo:0}
execute if score ${S('signed')} matches 0 if score ${S('a12')} matches ..-1 run data remove storage test: buff_eval.work
execute if score ${S('signed')} matches 0 if score ${S('a12')} matches ..-1 run return 0

# signed: 0クランプせず、負の小計を大きさへ反転してpropagateし直し、signを-1にする。
# a12反転後は..-1判定が使えなくなるので、先にflipフラグへ結果を控える
scoreboard players set ${S('flip')} 0
execute if score ${S('signed')} matches 1 if score ${S('a12')} matches ..-1 run scoreboard players set ${S('flip')} 1
${seq(13, i => flip(`scoreboard players operation ${S('a' + i)} *= ${S('neg1')}`))}
${flip(`function ${ID}/propagate`)}
${flip(`scoreboard players set ${S('sign')} -1`)}

execute if score ${S('has_max')} matches 1 run function ${ID}/cap

# 範囲の境界。int は [-2^31, 2^31-1]、big は big/max・big/min と同じ [-2147483647|0000, 2147483647|9999]
scoreboard players operation ${S('sgn')} = ${S('sign')}
execute if score ${S('big')} matches 0 run function ${ID}/bound_int
execute if score ${S('big')} matches 1 if score ${S('sgn')} matches 1.. run function ${ID}/bound_big_pos
execute if score ${S('big')} matches 1 if score ${S('sgn')} matches ..0 run function ${ID}/bound_big_neg
function ${ID}/cmp_bound

execute if score ${S('big')} matches 0 if score ${S('gt')} matches 1 run data modify storage test: buff_eval.result set value {ok:0b,error:"out_of_range"}
execute if score ${S('big')} matches 0 if score ${S('gt')} matches 1 run data remove storage test: buff_eval.work
execute if score ${S('big')} matches 0 if score ${S('gt')} matches 1 run return 0
execute if score ${S('big')} matches 0 run return run function ${ID}/out_int
function ${ID}/out_big
`;

files.cap = `#> ${ID}/cap
# 大きさをmaxの桁と比べて上回っていればmaxに置き換える(符号はこの後で乗せる。maxは非負)
scoreboard players operation ${S('v')} = ${S('max')}
scoreboard players operation ${S('l')} = ${S('max_l')}
scoreboard players operation ${S('vb')} = ${S('max_big')}
function ${ID}/digits
${seq(7, i => `scoreboard players operation ${S('c' + i)} = ${S('g' + i)}`)}
function ${ID}/cmp_bound
execute if score ${S('gt')} matches 0 run return 0
${seq(7, i => `scoreboard players operation ${S('a' + (i + 2))} = ${S('c' + i)}`)}
${seq(4, i => `scoreboard players set ${S('a' + (i + 9))} 0`)}
`;

const setC = (arr) => arr.map((v, i) => `scoreboard players set ${S('c' + i)} ${v}`).join('\n');
files.bound_int = `#> ${ID}/bound_int
# 2147483647 の桁。負なら 2147483648(int32に収まらないので c0 だけ差し替える)
${setC([47, 36, 48, 47, 21, 0, 0])}
execute if score ${S('sgn')} matches ..-1 run scoreboard players set ${S('c0')} 48
`;
files.bound_big_pos = `#> ${ID}/bound_big_pos
# 2147483647|9999 の桁
${setC([99, 99, 47, 36, 48, 47, 21])}
`;
files.bound_big_neg = `#> ${ID}/bound_big_neg
# 2147483647|0000 の桁
${setC([0, 0, 47, 36, 48, 47, 21])}
`;

files.out_int = `#> ${ID}/out_int
# 大きさ a2..a6 を int に組んで {ok,value} を書く。負の値から先に組み立てるとINT_MINまで桁あふれなく表現できる
scoreboard players set ${S('out')} 0
${[6, 5, 4, 3, 2].map(i => `scoreboard players operation ${S('out')} *= ${S('100')}\nscoreboard players operation ${S('out')} -= ${S('a' + i)}`).join('\n')}
execute if score ${S('sgn')} matches 1.. run scoreboard players operation ${S('out')} *= ${S('neg1')}
data remove storage test: buff_eval.work
data modify storage test: buff_eval.result set value {ok:1b}
execute store result storage test: buff_eval.result.value int 1 run scoreboard players get ${S('out')}
`;

files.out_big = `#> ${ID}/out_big
# 大きさ a2..a8 を hi/lo に組み、符号を乗せて {ok,hi,lo} を書く。範囲外なら境界の値(飽和値)を ok:0b と一緒に書く
${seq(7, i => `execute if score ${S('gt')} matches 1 run scoreboard players operation ${S('a' + (i + 2))} = ${S('c' + i)}`)}
scoreboard players operation ${S('lo')} = ${S('a3')}
scoreboard players operation ${S('lo')} *= ${S('100')}
scoreboard players operation ${S('lo')} += ${S('a2')}
scoreboard players operation ${S('hi')} = ${S('a8')}
${[7, 6, 5, 4].map(i => `scoreboard players operation ${S('hi')} *= ${S('100')}\nscoreboard players operation ${S('hi')} += ${S('a' + i)}`).join('\n')}
# -(hi|lo) は lo が0なら -hi|0、そうでなければ (-hi-1)|(10000-lo)(lo はいつも 0〜9999)
execute if score ${S('sgn')} matches ..0 run scoreboard players operation ${S('hi')} *= ${S('neg1')}
execute if score ${S('sgn')} matches ..0 unless score ${S('lo')} matches 0 run scoreboard players remove ${S('hi')} 1
execute if score ${S('sgn')} matches ..0 unless score ${S('lo')} matches 0 run scoreboard players operation ${S('lo')} *= ${S('neg1')}
execute if score ${S('sgn')} matches ..0 unless score ${S('lo')} matches 0 run scoreboard players add ${S('lo')} 10000
data remove storage test: buff_eval.work
data modify storage test: buff_eval.result set value {ok:1b}
execute if score ${S('gt')} matches 1 run data modify storage test: buff_eval.result set value {ok:0b,error:"out_of_range"}
execute store result storage test: buff_eval.result.hi int 1 run scoreboard players get ${S('hi')}
execute store result storage test: buff_eval.result.lo int 1 run scoreboard players get ${S('lo')}
`;

const MARK = '# 自動生成: tools/bignum/gen-eval.cjs。直接編集しない(生成元を直して再生成する)';
for (const [n, t] of Object.entries(files)) fs.writeFileSync(path.join(dir, n + '.mcfunction'), t.replace('\n', '\n' + MARK + '\n').replace(/\n/g, '\r\n'));
console.log('wrote', Object.keys(files).length, 'files to', dir);
const r = cp.spawnSync(process.execPath, [path.join(ROOT, 'tools', 'impdoc', 'impdoc.cjs')], { stdio: 'inherit' });
process.exitCode = r.status;
