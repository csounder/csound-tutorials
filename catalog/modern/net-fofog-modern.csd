<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-fofog-modern.csd: fof2 and fog on One Sound
// Unknown author. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 1024, 7, 0, 1024, 1)  // STRAIGHT LINE RISE
Tab10@global:i = ftgen(10, 0, 131072, 1, "hellorcb.aif", 0, 4, 0)  // SOME SOUND FILE, USE CONTINUOUS SOUND

instr 1                     // test fof2
  nsnd:i = 10               // ifna, INPUT SOUND FILE THROUGH gen 01
  bas:i = sr / ftlen(nsnd)  // 1:1 playback rate
  fund:k = p5
  olaps:i = p5 * 2
  form:k = linseg:k(bas, p3 / 4, bas, p3 / 4, bas * 0.5, p3 / 4, bas * 2)
  dur:k = 0.75
  kphs:k = line:k(0, p3, 1)
  // ar       fof2      xamp, xfund, xform, koct, kband, kris, kdur, kdec, iolaps, ifna, ifnb, itotdur, kphs, kgliss
  a1:a = fof2(p4, fund, form, 0, 0, dur / 10, dur, dur / 10, olaps, nsnd, 2, p3, kphs, 0)
  outall a1
endin

instr 2                     // test FOG
  nsnd:i = 10               // ifna, INPUT SOUND FILE THROUGH gen 01
  bas:i = sr / ftlen(nsnd)  // 1:1 playback rate
  fund:k = p5
  olaps:i = p5 * 2
  form:k = linseg:k(1, p3 / 4, 1, p3 / 4, 0.8, p3 / 4, 1.2)
  dur:k = 0.19
  spd:a = line:a(0, p3, 1)  // MUST BE A-RATE, ERROR IN DOCUMENTATION (or code)
  // ar       fog       xamp, xdens, xtrans, xspd, koct, kband, kris, kdur, kdec, iolaps, ifna, ifnb, itotdur[, iphs][, itmode]
  a1:a = fog(p4, fund, form, spd, 0, 0, dur / 10, dur, dur / 10, olaps, nsnd, 2, p3, 0, 1)
  outall a1
endin
</CsInstruments>
<CsScore>
i 1 0  10 .305 5  // PLAY FOF2 WITH SOME TIME-STRETCH & PITCH CHANGE
i 2 10 20 .305 5  // ...AND THEN FOG
s
i 1 0  10 .153 50  // PLAY FOF2 WITH SOME TIME-STRETCH & PITCH CHANGE
i 2 10 20 .153 50  // ...AND THEN FOG
s
i 1 0  10 .0305 500  // PLAY FOF2 WITH SOME TIME-STRETCH & PITCH CHANGE
i 2 10 20 .0305 500  // ...AND THEN FOG
</CsScore>
</CsoundSynthesizer>
