<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-johnson-memorial-day-modern.csd: Memorial Day
// Aaron Krister Johnson. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ; global channel signals
gaL@global:a init 0
gaR@global:a init 0
// ; base pitch info
gbase@global:i = 256 * (8 / 9)
gedo@global:i = 31
// ; sine wave table
gsine@global:i = ftgen(1, 0, 16384, 10, 1)
// ; basic envelope for background "horns"
ghenv@global:i = ftgen(10, 0, 8192, 25, 0, 0.01, 2731, 1, 5461, 1, 8192, 0.01)
// ; index envelope for bells
gbienv@global:i = ftgen(20, 0, 8192, 25, 0, 0.01, 11, 3.2, 19, 0.1, 8192, 0.01)
// ; vol envelope for bells
gbvenv@global:i = ftgen(21, 0, 8192, 25, 0, 0.01, 11, 1, 8192, 0.01)
// ; horn event lengths 1
ghev1@global:i = ftgen(11, 0, 5, -2, 11, 7, 5, 7, 7)
// ; horn event lengths 2
ghev2@global:i = ftgen(12, 0, 5, -2, 7, 7, 11, 5, 11)
// ; background pitches
gihp@global:i = ftgen(13, 0, 32, -2, 1 / 4, 1 / 2, 3 / 4, 1 / 1, 5 / 4, 4 / 3, 9 / 8, 5 / 4, 1 / 1, 1 / 2, 3 / 4, 1 / 1, 5 / 4, 4 / 3, 9 / 8, 3 / 2, 3 / 4)
// ; translate rational pitches to EDO pitches
ghpedo@global:i = ftgen(14, 0, 32, -2, 0)
gloop@global:i = 0
while gloop < 32 do
cur:i = table:i(gloop, gihp)
deg:i = round(logbtwo(cur) * gedo)
pch:i = gbase * pow(2, deg / gedo)
tablew pch, gloop, ghpedo
gloop += 1
od
// ; bell melody pitches
gb_all@global:i = ftgen(15, 0, 256, -2, 15 / 8, 1, 1, 9 / 4, 1, 1, 2 / 1, 2, 1, 3 / 2, 3, 1, 4 / 3, 1, 1, 3 / 2, 1, 1, 5 / 3, 3, 1, 7 / 4, 7, 1, 7 / 4, 28, 0, 4 / 3, 1, 1, 5 / 3, 1, 1, 3 / 2, 2, 1, 9 / 8, 3, 1, 1 / 1, 1, 1, 9 / 8, 1, 1, 5 / 4, 3, 1, 1 / 1, 7, 1, 1 / 1, 31, 0, 15 / 8, 1, 1, 9 / 4, 1, 1, 2 / 1, 2, 1, 3 / 2, 3, 1, 4 / 3, 1, 1, 3 / 2, 1, 1, 5 / 3, 3, 1, 7 / 4, 7, 1, 7 / 4, 28, 0, 4 / 3, 1, 1, 5 / 3, 1, 1, 3 / 2, 2, 1, 9 / 8, 3, 1, 1 / 1, 1, 1, 9 / 8, 1, 1, 5 / 4, 3, 1, 1 / 1, 7, 1, 1 / 1, 31, 0, 1 / 1, 1, 1, 9 / 8, 1, 1, 4 / 3, 2, 1, 5 / 4, 3, 1, 3 / 2, 7, 1, 3 / 2, 9, 0, 9 / 8, 1, 1, 5 / 4, 1, 1, 3 / 2, 2, 1, 4 / 3, 3, 1, 5 / 3, 7, 1, 5 / 3, 9, 0, 7 / 4, 1, 1, 7 / 4, 2, 1, 15 / 8, 1, 1, 15 / 8, 1, 1, 9 / 4, 2, 1, 2 / 1, 1, 1, 5 / 3, 2, 1, 4 / 3, 1, 1, 3 / 2, 3, 1, 5 / 4, 2, 1, 4 / 3, 1, 1, 9 / 8, 13, 1, 9 / 8, 23, 0, 15 / 8, 1, 1, 9 / 4, 1, 1, 2 / 1, 2, 1, 3 / 2, 3, 1, 4 / 3, 1, 1, 3 / 2, 1, 1, 5 / 3, 3, 1, 7 / 4, 7, 1, 7 / 4, 28, 0, 4 / 3, 1, 1, 5 / 3, 1, 1, 3 / 2, 2, 1, 9 / 8, 3, 1, 1 / 1, 1, 1, 9 / 8, 1, 1, 5 / 4, 3, 1, 1 / 1, 7, 1, 1 / 1, 31, 0)
// ; unwrap the above "all" table into 3 different tables:
gb_pch@global:i = ftgen(16, 0, 128, -2, 0)
gb_len@global:i = ftgen(17, 0, 128, -2, 0)
gb_gate@global:i = ftgen(18, 0, 128, -2, 0)
gloop = 0
while gloop < 128 do
cur_pch:i = table:i(gloop * 3, gb_all)
deg = round(logbtwo(cur_pch) * gedo)
pch = gbase * 2 * pow(2, deg / gedo)
tablew pch, gloop, gb_pch
cur_len:i = table:i(gloop * 3 + 1, gb_all)
tablew cur_len, gloop, gb_len
cur_gate:i = table:i(gloop * 3 + 2, gb_all)
tablew cur_gate, gloop, gb_gate
gloop += 1
od
instr 1999    // the end
  event_i "e", 0, 276
endin

instr fm_horn_1_trig
  time_unit:i = 0.53
  istart:i = 0
  loop:i = 5
  initndx:i = 0
  fn_times:i = ghev1
  p_start:i = 0
  p_loop:i = 17
  p_initndx:i = 0
  fn_pchs:i = ghpedo
  amp:i = 0.6
  ipan:i = 0.1
  dur:k init 0
  pch:k init 0
  trig:k = seqtime(time_unit, istart, loop, initndx, fn_times)
  trigseq trig, istart, loop, initndx, fn_times, dur
  trigseq trig, p_start, p_loop, p_initndx, fn_pchs, pch
  schedkwhennamed trig, 0, 0, "fm_horn", 0, dur, amp, pch, ipan
endin

instr fm_horn_2_trig
  time_unit:i = 0.53
  istart:i = 0
  loop:i = 5
  initndx:i = 0
  fn_times:i = ghev2
  p_start:i = 0
  p_loop:i = 17
  p_initndx:i = 1
  fn_pchs:i = ghpedo
  amp:i = 0.6
  ipan:i = 0.9
  dur:k init 0
  pch:k init 0
  trig:k = seqtime(time_unit, istart, loop, initndx, fn_times)
  trigseq trig, istart, loop, initndx, fn_times, dur
  trigseq trig, p_start, p_loop, p_initndx, fn_pchs, pch
  schedkwhennamed trig, 0, 0, "fm_horn", 0, dur, amp, pch, ipan
endin

instr fm_bell_trig
  // timing sequence
  time_unit:i = 0.53
  istart:i = 0
  loop:i = 128
  initndx:i = 0
  fn_times:i = gb_len
  // pitch sequence
  p_start:i = 0
  p_loop:i = 128
  p_initndx:i = 0
  fn_pchs:i = gb_pch
  // gate sequence
  o_start:i = 0
  o_loop:i = 128
  o_initndx:i = 0
  fn_gate:i = gb_gate
  // the rest of the things
  dur:k init 0
  pch:k init 0
  gate:k init 0
  trig:k = seqtime(time_unit, istart, loop, initndx, fn_times)
  trigseq trig, istart, loop, initndx, fn_times, dur
  trigseq trig, p_start, p_loop, p_initndx, fn_pchs, pch
  trigseq trig, o_start, o_loop, o_initndx, fn_gate, gate
  schedkwhennamed trig, 0, 0, "fm_bell", 0, dur, gate, pch
endin

instr fm_drone
  dur:i = 3600
  amp:i = 0.65
  pch:i = gbase * 0.25
  car:i = 1
  ratio:i = 1
  idx:i = 3.1415
  sine:i = 1
  env:k = expsegr:k(0.001, 2, amp, 0, amp, 10, 0.001)
  env = env - 0.01
  jit1:k = jitter(1, 0.4, 3.7)
  jit2:k = jitter(1, 0.4, 3.7)
  pch1:k = pch + jit1
  pch2:k = pch + jit2
  fm0:a = foscil(env, pch1, car, ratio, idx, sine)
  fm1:a = foscil(env, pch2, car, ratio, idx, sine)
  gaL += fm0
  gaR += fm1
endin

instr fm_horn
  dur:i = p3  // * (47/53)
  amp:i = p4
  pch:i = p5
  pchdet:i = pch * 1.002997
  ipan:i = p6
  pandet:i = 0.5 + ((ipan - 0.5) / 2)
  sine:i = 1
  del:i = 0
  envfn:i = 10
  car:i = 1
  ratio:i = 1
  ratdet:i = 1.001
  env:k = oscil1(del, amp, dur, envfn)
  fm1:a = foscil(env, pch, car, ratdet, env * 2.5, sine)
  fm2:a = foscil(env, pchdet, car, ratio, env * 2.5, sine)
  fm1L:a, fm1R:a pan2 fm1, pandet
  fm2L:a, fm2R:a pan2 fm2, ipan
  gaL += fm1L + fm2L
  gaR += fm1R + fm2R
endin

instr fm_bell
  dur1:i = 2.5
  dur2:i = 5
  del:i = 0
  amp:i = p4 * 0.13
  pch:i = p5
  pan1:i = 0.3
  ipan2:i = 0.6
  pan3:i = 0.4
  pan4:i = 0.7
  sine:i = 1
  ienv:i = gbienv
  venv:i = gbvenv
  car:i = 1
  ratio1:i = 2.667
  ratio2:i = 1
  ienv1:k = oscil1(del, amp, dur1, ienv)
  venv1:k = oscil1(del, amp, dur1, venv)
  ienv2:k = oscil1(del, amp, dur2, ienv)
  venv2:k = oscil1(del, amp, dur2, venv)
  vib:k = oscil:k(4, 6, sine)
  fm1:a = foscil(venv1, pch, car, ratio1, ienv1, sine)
  fm2:a = foscil(venv1, pch, car * 2.01, ratio1, ienv1, sine)
  fm3:a = foscil(venv2, k(pch) + vib, car, ratio2, ienv2, sine)
  fm4:a = foscil(venv2, k(pch) + vib, car * 2.01, ratio2, ienv2, sine)
  fm1L:a, fm1R:a pan2 fm1, pan1
  fm2L:a, fm2R:a pan2 fm2, ipan2
  fm3L:a, fm3R:a pan2 fm3, pan3
  fm4L:a, fm4R:a pan2 fm4, pan4
  gaL += fm1L + fm2L + fm3L + fm4L
  gaR += fm1R + fm2R + fm3R + fm4R
endin

instr reverb
  ifb:i = 0.97
  fco:i = 8000
  wet:i = 0.45
  dry:i = (1 - wet)
  iscale:i = 0.17
  dryL:a = gaL
  dryR:a = gaR
  wetL:a, wetR:a reverbsc dryL, dryR, ifb, fco
  sigL:a = ((dryL * dry) + (wetL * wet)) * iscale
  sigR:a = ((dryR * dry) + (wetR * wet)) * iscale
  sigL = dcblock(sigL)
  sigR = dcblock(sigR)
  // ; 10-band EQ
  qvar:i = 1.414
  vol1:i = ampdb(1.08)
  vol2:i = ampdb(0.1)
  vol3:i = ampdb(5.024)
  vol4:i = ampdb(-11.132)
  vol5:i = ampdb(-11.132)
  vol6:i = ampdb(-3.4480)
  vol7:i = ampdb(0.888)
  vol8:i = ampdb(1.476)
  vol9:i = ampdb(1.476)
  vol10:i = ampdb(0)
  // ; left channel EQ
  le1:a = butterbp(sigL, 31, 31 / qvar)
  lo1:a = le1 * vol1
  le2:a = butterbp(sigL, 63, 63 / qvar)
  lo2:a = le2 * vol2
  le3:a = butterbp(sigL, 125, 125 / qvar)
  lo3:a = le3 * vol3
  le4:a = butterbp(sigL, 250, 250 / qvar)
  lo4:a = le4 * vol4
  le5:a = butterbp(sigL, 500, 500 / qvar)
  lo5:a = le5 * vol5
  le6:a = butterbp(sigL, 1000, 1000 / qvar)
  lo6:a = le6 * vol6
  le7:a = butterbp(sigL, 2000, 2000 / qvar)
  lo7:a = le7 * vol7
  le8:a = butterbp(sigL, 4000, 4000 / qvar)
  lo8:a = le8 * vol8
  le9:a = butterbp(sigL, 8000, 8000 / qvar)
  lo9:a = le9 * vol9
  le10:a = butterbp(sigL, 16000, 16000 / qvar)
  lo10:a = le10 * vol10
  // ; right channel EQ
  re1:a = butterbp(sigR, 31, 31 / qvar)
  ro1:a = re1 * vol1
  re2:a = butterbp(sigR, 63, 63 / qvar)
  ro2:a = re2 * vol2
  re3:a = butterbp(sigR, 125, 125 / qvar)
  ro3:a = re3 * vol3
  re4:a = butterbp(sigR, 250, 250 / qvar)
  ro4:a = re4 * vol4
  re5:a = butterbp(sigR, 500, 500 / qvar)
  ro5:a = re5 * vol5
  re6:a = butterbp(sigR, 1000, 1000 / qvar)
  ro6:a = re6 * vol6
  re7:a = butterbp(sigR, 2000, 2000 / qvar)
  ro7:a = re7 * vol7
  re8:a = butterbp(sigR, 4000, 4000 / qvar)
  ro8:a = re8 * vol8
  re9:a = butterbp(sigR, 8000, 8000 / qvar)
  ro9:a = re9 * vol9
  re10:a = butterbp(sigR, 16000, 16000 / qvar)
  ro10:a = re10 * vol10
  // ; send to output
  fade:k = expseg:k((0.01), 4, (1.0), 251, (1.0), 15, (0.01))
  fade = (fade - 0.01)
  outL:a = (lo1 + lo2 + lo3 + lo4 + lo5 + lo6 + lo7 + lo8 + lo9 + lo10)
  outR:a = (ro1 + ro2 + ro3 + ro4 + ro5 + ro6 + ro7 + ro8 + ro9 + ro10)
  outs outL * fade, outR * fade
  clear gaL, gaR
endin
</CsInstruments>
<CsScore>
i 1999             0     276  // stops after 276 seconds
i "fm_drone"       0     271
i "fm_horn_1_trig" 0     271
i "fm_horn_2_trig" 0     271
i "fm_bell_trig"   46.11 224.89
i "reverb"         0     271
</CsScore>
</CsoundSynthesizer>
