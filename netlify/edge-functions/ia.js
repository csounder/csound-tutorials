/* /ia/PACK?z=PACK44.zip&f=folder/name.wav : one sound out of a zip of the One Laptop per Child library at the Internet Archive.
   Some of their servers break off when they unpack a file, so this reads only the part of the zip that holds the sound
   and hands it on as it is. The page unpacks it. Only the packs of this library are served. */
const PACKS = new Set('Berklee44v16 Boulanger44SystemSounds Berklee44v9 Berklee44v13 Berklee44Barkovich OpenPathMusic44V1 OpenPathMusic44V2 tamtam44old Berklee44v12 OpenPathMusic44V3 Berklee44Forsyth Berklee44v5 Berklee44v10 Berklee44v14 Berklee44v15 Boulanger44CsoundBookSelected OpenPathMusic44V5 Berklee44v8 Berklee44v1 Berklee44v4 Berklee44v3 Berklee44v2 olpcStartup44Boulanger Berklee44v6 BT AdamKeshen Berklee44BoulangerFX Berklee44v11 OpenPathMusic44V4 Berklee44v7 DianeDouglas ChenSokolovsky AndresCabrera AndrewSorkin DavePhillips AkitoVanTroyer ElaineWalker DavidCronkite TamTamDrumKits BoulangerPhilip AnthonyKozar ColmanOReilly BoulangerTamTamReplacements BoulangerColette FlavioTony BoulangerMarion EshanKhadaroo BoulangerAruba JacobJoaquin JayLeboeuf GregoryTripi JonathanHakakian FlavioGaete JeanLucCohen JeremyZuckerman GabrielPulido JonathanBailey JooWonPark MattLange Johnffitch LouCohen KeithMcMillen MichaelBierylo LisaLim MihirSarkar MatthewDavidson SandroRebel RommelMolina MarkDorflinger NilsVanOttorloo MichaelBechard MikeDiMattia NimalanYoganatha StephenMacLean PrentRodgers TimMortimer RistoHolopainen PeimanKhosravi TrevorBresaw'.split(' '));
const no = (t, s = 404) => new Response(t, { status: s, headers: { 'access-control-allow-origin': '*' } });
const plain = s => s.replace(/[^\x20-\x7e]+/g, '?');

export default async req => {
  const u = new URL(req.url), id = u.pathname.split('/')[2], z = u.searchParams.get('z') || '', f = u.searchParams.get('f') || '';
  if (!PACKS.has(id) || !/^\w+\.zip$/.test(z) || !f) return no('This sound is not in the library.');
  const zip = `https://archive.org/download/${id}/${z}`;
  const part = async range => {
    for (let k = 0; ; k++) {
      try {
        const r = await fetch(zip, { headers: { Range: 'bytes=' + range } });
        if (r.status !== 206) throw Error('status ' + r.status);
        return [new Uint8Array(await r.arrayBuffer()), +r.headers.get('content-range').split('/')[1]];
      } catch (e) { if (k > 1) throw e; }
    }
  };
  try {
    let [t, total] = await part('-65557'), d = new DataView(t.buffer), e = t.length - 22;
    while (e >= 0 && d.getUint32(e, true) !== 0x06054b50) e--;              // the end of the table of contents
    if (e < 0) return no('The zip could not be read.', 502);
    const size = d.getUint32(e + 12, true), at = d.getUint32(e + 16, true), start = total - t.length;
    if (at < start) [t] = await part(`${at}-${at + size - 1}`); else t = t.subarray(at - start, at - start + size);
    d = new DataView(t.buffer, t.byteOffset, t.length);
    let hit = null;
    for (let p = 0; p + 46 <= t.length && d.getUint32(p, true) === 0x02014b50;) {
      const n = d.getUint16(p + 28, true), name = new TextDecoder().decode(t.subarray(p + 46, p + 46 + n));
      if (name === f || (plain(name) === plain(f) && !hit)) hit = { m: d.getUint16(p + 10, true), c: d.getUint32(p + 20, true), s: d.getUint32(p + 24, true), o: d.getUint32(p + 42, true), n };
      p += 46 + n + d.getUint16(p + 30, true) + d.getUint16(p + 32, true);
    }
    if (!hit) return no('There is no such sound in this pack.');
    if (hit.c > 6e7) return no('This sound is too long for this way.', 413);
    const [b] = await part(`${hit.o}-${Math.min(total - 1, hit.o + 30 + hit.n + 1024 + hit.c)}`), h = new DataView(b.buffer), k = 30 + h.getUint16(26, true) + h.getUint16(28, true);
    return new Response(b.subarray(k, k + hit.c), { headers: { 'content-type': 'application/octet-stream', 'x-method': String(hit.m), 'x-size': String(hit.s), 'access-control-allow-origin': '*', 'access-control-expose-headers': 'x-method, x-size', 'cache-control': 'public, max-age=31536000, immutable', 'netlify-cdn-cache-control': 'public, max-age=31536000, durable' } });
  } catch (e) { return no('The Internet Archive did not answer: ' + e.message, 502); }
};

export const config = { path: '/ia/*', cache: 'manual' };
