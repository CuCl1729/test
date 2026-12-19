// HUD(アクションバーに重ねる HP・MP のゲージと数字)。hud.json の宣言から、リソースパックのフォント・画像・文字用シェーダーと、
// データパックの表(init/asset/icon/generated/hud)を作る。build.cjs から呼ぶ。
//
// アクションバーの文字はメッセージの長さで左右にずれるので、HUD の文字は1文字ずつ置き場所を色に書き、シェーダーがそこへ置き直す。
//   色 = #RRGGBB。R = 0xE0 + 種類(KIND の r)、G = 画面の中央から文字の左端までの x + 128、B = 画面の下端から文字の上端までの y
//   シェーダーは種類から文字の大きさを知り、UV の端数(文字の置き場は 256 ドット四方で、UV は 0.01 ドット内側)で四隅を決める。色は白に戻す(色は画像に描いてある)
// HUD の文字はそれぞれ、送り幅と同じだけ戻る空白と組にする。HUD の幅が 0 になり、メッセージは今までどおり中央に出る
const KIND = {
  gauge: { r: 0xe0, w: 81, h: 9 },
  digit: { r: 0xe1, w: 4, h: 6 },
  icon: { r: 0xe2, w: 8, h: 8 },
};
const LEVELS = 80; // ゲージの塗り(中の 79 ドットを 0〜79 ドット)
const SLOTS = 11; // 数字の枠(斜線の左右それぞれ。「999,999,999」まで)

const DIGITS = {
  0: ['###', '#.#', '#.#', '#.#', '###'],
  1: ['.#.', '##.', '.#.', '.#.', '###'],
  2: ['###', '..#', '###', '#..', '###'],
  3: ['###', '..#', '.##', '..#', '###'],
  4: ['#.#', '#.#', '###', '..#', '..#'],
  5: ['###', '#..', '###', '..#', '###'],
  6: ['###', '#..', '###', '#.#', '###'],
  7: ['###', '..#', '..#', '.#.', '.#.'],
  8: ['###', '#.#', '###', '#.#', '###'],
  9: ['###', '#.#', '###', '..#', '###'],
  ',': ['...', '...', '...', '.#.', '#..'],
  '.': ['...', '...', '...', '...', '.#.'],
  '/': ['..#', '..#', '.#.', '#..', '#..'],
  '-': ['...', '...', '###', '...', '...'],
};
const ICONS = {
  burnout: { color: '#ff8a20', art: ['...#....', '...##...', '..###.#.', '..#####.', '.######.', '.##..##.', '.#....#.', '..####..'] },
};
// 隠すバニラの HUD(ハート・満腹度・防具・泡)。乗り物のハートは残す
const HIDDEN = [
  ...['container', 'container_blinking', 'container_hardcore', 'container_hardcore_blinking'],
  ...['', 'absorbing_', 'frozen_', 'poisoned_', 'withered_'].flatMap((t) => ['', 'hardcore_'].flatMap((hc) => ['full', 'half'].flatMap((fh) => ['', '_blinking'].map((b) => t + hc + fh + b)))),
].map((n) => `heart/${n}`).concat(
  ['food_empty', 'food_empty_hunger', 'food_full', 'food_full_hunger', 'food_half', 'food_half_hunger'],
  ['armor_empty', 'armor_full', 'armor_half'],
  ['air', 'air_bursting', 'air_empty'],
);

const rgb = (hex) => [1, 3, 5].map((i) => parseInt(hex.slice(i, i + 2), 16));
const hex2 = (n) => n.toString(16).toUpperCase().padStart(2, '0');
const esc = (str) => [...str].map((c) => '\\u' + c.codePointAt(0).toString(16).toUpperCase().padStart(4, '0')).join('');
const u = (cp) => '\\u' + cp.toString(16).padStart(4, '0');

module.exports = function hud(DATA, png, vanillaVsh) {
  const errors = [];
  // シールドの枠: ゲージの外側を太さ T で囲む文字。上・左・下の辺で、上下の長さはシールド ÷ 最大。最大以上なら右の辺も閉じる
  const FRAME = { thickness: 2, color: '#ffffff', ...(DATA.frame || {}) };
  const T = FRAME.thickness;
  const KINDS = { ...KIND, frame: { r: 0xe3, w: KIND.gauge.w + 2 * T, h: KIND.gauge.h + 2 * T } };
  const gaugeIds = Object.keys(DATA.gauges);
  const iconIds = Object.keys(ICONS);
  const digitKeys = Object.keys(DIGITS);
  // 文字コード: ゲージは色ごとに 0xE000 + 色の番号 × 0x100 + 塗り、数字は 0xE800〜、アイコンは 0xE900〜。戻る空白は 0xF001〜(種類の順)
  const cpGauge = (ci, lv) => 0xe000 + ci * 0x100 + lv;
  const cpDigit = (k) => 0xe800 + digitKeys.indexOf(k);
  const cpIcon = (k) => 0xe900 + iconIds.indexOf(k);
  const cpFrame = (lv) => 0xea00 + lv;
  const back = { gauge: 0xf001, digit: 0xf002, icon: 0xf003, frame: 0xf004 };
  // 右端の列に見えない点(アルファ 13、シェーダーが捨てる)を置き、どの文字も送り幅を「幅 + 1」にそろえる
  const pad = (px, w, x, y) => { const o = (y * w + x) * 4; if (px[o + 3] === 0) px.writeUInt32BE(0xffffff0d, o); };
  const put = (px, w, x, y, c) => px.writeUInt32BE(((c[0] << 24) | (c[1] << 16) | (c[2] << 8) | c[3]) >>> 0, (y * w + x) * 4);

  const files = {};
  const providers = [];
  gaugeIds.forEach((id, ci) => {
    const { w, h } = KIND.gauge;
    const px = Buffer.alloc(w * h * LEVELS * 4);
    const fill = rgb(DATA.gauges[id]);
    const light = fill.map((v) => Math.round(v + (255 - v) * 0.35));
    for (let lv = 0; lv < LEVELS; lv++) {
      for (let y = 0; y < h; y++) for (let x = 0; x < w; x++) {
        const edge = x === 0 || y === 0 || x === w - 1 || y === h - 1;
        const filled = !edge && x - 1 < lv;
        put(px, w, x, lv * h + y, edge ? [20, 20, 20, 255] : filled ? [...(y === 1 ? light : fill), 255] : [0, 0, 0, 150]);
      }
    }
    files[`assets/test/textures/font/hud_gauge_${id}.png`] = png(w, h * LEVELS, px);
    providers.push({ type: 'bitmap', file: `test:font/hud_gauge_${id}.png`, height: h, ascent: 7, chars: Array.from({ length: LEVELS }, (_, lv) => u(cpGauge(ci, lv))) });
  });
  {
    const { w, h } = KIND.digit;
    const W = w * digitKeys.length;
    const px = Buffer.alloc(W * h * 4);
    digitKeys.forEach((k, i) => {
      const art = DIGITS[k];
      art.forEach((l, y) => [...l].forEach((p, x) => { if (p === '#') put(px, W, i * w + x + 1, y + 1, [63, 63, 63, 255]); }));
      art.forEach((l, y) => [...l].forEach((p, x) => { if (p === '#') put(px, W, i * w + x, y, [255, 255, 255, 255]); }));
      pad(px, W, i * w + w - 1, h - 1);
    });
    files['assets/test/textures/font/hud_digits.png'] = png(W, h, px);
    providers.push({ type: 'bitmap', file: 'test:font/hud_digits.png', height: h, ascent: 6, chars: [digitKeys.map((k) => u(cpDigit(k))).join('')] });
  }
  {
    const { w, h } = KIND.icon;
    const W = w * iconIds.length;
    const px = Buffer.alloc(W * h * 4);
    iconIds.forEach((k, i) => {
      const c = [...rgb(ICONS[k].color), 255];
      ICONS[k].art.forEach((l, y) => [...l].forEach((p, x) => { if (p === '#') put(px, W, i * w + x, y, c); }));
      pad(px, W, i * w + w - 1, h - 1);
    });
    files['assets/test/textures/font/hud_icons.png'] = png(W, h, px);
    providers.push({ type: 'bitmap', file: 'test:font/hud_icons.png', height: h, ascent: 7, chars: [iconIds.map((k) => u(cpIcon(k))).join('')] });
  }
  {
    // 段階 lv(1〜LEVELS-1)は上下の辺の長さ、LEVELS は右の辺まで閉じた枠。0 は使わない(シールドが無いときは文字を出さない)
    const { w, h } = KINDS.frame;
    const c = [...rgb(FRAME.color), 255];
    const px = Buffer.alloc(w * h * (LEVELS + 1) * 4);
    for (let lv = 0; lv <= LEVELS; lv++) {
      const len = lv >= LEVELS ? w : T + Math.round((KIND.gauge.w * lv) / LEVELS);
      for (let y = 0; y < h; y++) for (let x = 0; x < w; x++) {
        const on = lv > 0 && (x < T || ((y < T || y >= h - T) && x < len) || (lv >= LEVELS && x >= w - T));
        if (on) put(px, w, x, lv * h + y, c);
      }
      pad(px, w, w - 1, lv * h + h - 1);
    }
    files['assets/test/textures/font/hud_frame.png'] = png(w, h * (LEVELS + 1), px);
    providers.push({ type: 'bitmap', file: 'test:font/hud_frame.png', height: h, ascent: h - 2, chars: Array.from({ length: LEVELS + 1 }, (_, lv) => u(cpFrame(lv))) });
  }
  providers.push({ type: 'space', advances: Object.fromEntries(Object.entries(back).map(([k, cp]) => [u(cp), -(KINDS[k].w + 1)])) });
  files['assets/test/font/hud.json'] = JSON.stringify({ providers }, null, 4).replace(/\\\\u/g, '\\u') + '\n';

  const blank = png(9, 9, Buffer.alloc(9 * 9 * 4));
  for (const n of HIDDEN) files[`assets/minecraft/textures/gui/sprites/hud/${n}.png`] = blank;

  // ---- シェーダー: バニラの text.vsh の最後に、HUD の文字を置き直す処理を足す
  const marker = '    texCoord0 = UV0;\n}';
  if (!vanillaVsh.includes(marker)) errors.push('text.vsh の終わりの形が変わった(tools/icons/vanilla-text.vsh を新しい版のものにして hud.cjs を直す)');
  const sizes = Object.values(KINDS).map((k) => `kind == ${k.r & 15} ? vec2(${k.w}.0, ${k.h}.0) : `).join('') + 'vec2(0.0)';
  files['assets/minecraft/shaders/core/text.vsh'] = vanillaVsh.replace(marker, `    texCoord0 = UV0;

    // 自動生成: tools/icons/hud.cjs。HUD の文字(GUI のアクションバーの高さにあり、R が 0xE0〜0xEF の色の文字)を、色に書いた場所へ置き直す
#ifndef AFFECTED_BY_FOG_AND_LIGHT
    ivec3 hud = ivec3(round(Color.rgb * 255.0));
    if ((hud.r & 0xF0) == 0xE0 && ProjMat[2][3] == 0.0 && ProjMat[3][3] == 1.0) {
        vec2 gui = vec2(2.0 / ProjMat[0][0], -2.0 / ProjMat[1][1]);
        if (Position.y > gui.y - 100.0 && Position.y < gui.y - 40.0) {
            int kind = hud.r & 15;
            vec2 size = ${sizes};
            // 文字の画像は 256×256 の置き場にあり、UV は端から 0.01 ドット内側(左上は .01、右下は .99)。頂点の番号は描く単位の始まりがずれるので使えない
            vec2 off = step(0.5, fract(UV0 * 256.0));
            vec2 p = vec2(gui.x * 0.5 + float(hud.g - 128), gui.y - float(hud.b)) + off * size;
            gl_Position = ProjMat * ModelViewMat * vec4(p, Position.z, 1.0);
            vertexColor = vec4(1.0, 1.0, 1.0, Color.a);
        }
    }
#endif
}`);

  // ---- データパックの表
  const comp = (kind, x, y) => {
    if (x + 128 < 0 || x + 128 > 255 || y < 0 || y > 255) errors.push(`HUD の位置 (${x}, ${y}) が色に書ける範囲(x -128〜127、y 0〜255)の外`);
    return `{text:"",font:"test:hud",color:"#${hex2(KINDS[kind].r)}${hex2((x + 128) & 255)}${hex2(y & 255)}",shadow_color:0}`;
  };
  const list = [];
  const els = DATA.elements.map((e) => {
    const head = `{id:"${e.id}",kind:"${e.kind}",stat:"${e.stat}",max:"${e.max || ''}",color:"${e.color || ''}",icon:"${e.icon || ''}",hide:"${e.hide || ''}",frame:"${e.frame || ''}"}`;
    list.push(head);
    if (e.kind === 'gauge') {
      if (!DATA.gauges[e.color]) errors.push(`HUD ${e.id} の色 ${e.color} が gauges にない`);
      // 斜線をゲージの真ん中に置き、今の値は斜線の左へ右詰め、最大値は右へ左詰め。数字は上下の中ほど
      const sx = e.x + 38;
      const l = Array.from({ length: SLOTS }, (_, j) => comp('digit', sx - 4 * (j + 1), e.y - 2));
      const r = Array.from({ length: SLOTS }, (_, j) => comp('digit', sx + 4 * (j + 1), e.y - 2));
      const frame = e.frame ? `frame:${comp('frame', e.x - T, e.y + T)},` : '';
      return `${e.id}:{${frame}bar:${comp('gauge', e.x, e.y)},slash:${comp('digit', sx, e.y - 2)},l:[${l.join(',')}],r:[${r.join(',')}]}`;
    }
    if (e.kind === 'number') {
      if (!ICONS[e.icon]) errors.push(`HUD ${e.id} のアイコン ${e.icon} がない`);
      const d = Array.from({ length: SLOTS }, (_, j) => comp('digit', e.x + 10 + 4 * j, e.y - 1));
      return `${e.id}:{icon:${comp('icon', e.x, e.y)},d:[${d.join(',')}]}`;
    }
    errors.push(`HUD ${e.id} の種類 ${e.kind} は gauge か number`);
    return '';
  });
  const glyph = (cp, kind) => `"${esc(String.fromCodePoint(cp, back[kind]))}"`;
  const gauges = gaugeIds.map((id, ci) => `${id}:[${Array.from({ length: LEVELS }, (_, lv) => glyph(cpGauge(ci, lv), 'gauge')).join(',')}]`);
  const ch = digitKeys.map((k) => `"${k}":${glyph(cpDigit(k), 'digit')}`);
  const icons = iconIds.map((k) => `${k}:${glyph(cpIcon(k), 'icon')}`);
  const frames = Array.from({ length: LEVELS + 1 }, (_, lv) => glyph(cpFrame(lv), 'frame'));
  const mcfunction = `#> test:init/asset/icon/generated/hud
# 自動生成: tools/icons/build.cjs(tools/icons/hud.cjs)。直接編集しない(tools/icons/hud.json を直して node tools/icons/build.cjs)
# HUD の宣言(hud)、部品(hud_t)と文字(hud_glyph)。hud[] = {id, kind:gauge|number, stat, max, color, icon, hide, frame}(使わないものは "")
#   hud_t.<id> はそれぞれの文字の部品(text は空、色が置き場所。test:ui/hud/render_<kind> が text を入れる)
#   gauge: bar(ゲージ)・slash(斜線)・l(今の値。斜線から左へ)・r(最大値。斜線から右へ)・frame(枠。frame があるとき)。number: icon・d(数字。左から)
#   hud_glyph: gauge.<色>[塗り 0〜${LEVELS - 1}]、frame[長さ 1〜${LEVELS - 1}、${LEVELS} は閉じた枠]、ch.<文字>(数字・, . / -)、icon.<名前>。どれも戻る空白付きで、送り幅は 0
# @within function test:init/asset/

data modify storage test: asset.hud set value [${list.join(',')}]
data modify storage test: asset.hud_t set value {${els.join(',')}}
data modify storage test: asset.hud_glyph set value {levels:${LEVELS},frame:[${frames.join(',')}],gauge:{${gauges.join(',')}},ch:{${ch.join(',')}},icon:{${icons.join(',')}}}
`;
  return { errors, files, mcfunction };
};
