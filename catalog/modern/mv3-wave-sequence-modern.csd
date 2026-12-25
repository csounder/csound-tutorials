<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-wave-sequence-modern.csd: Wave Sequence
// Steven Yi. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

g_bluemix_1_0@global:a init 0
g_bluemix_1_1@global:a init 0
g_bluesub_Master_0@global:a init 0
g_bluesub_Master_1@global:a init 0

g_blue_auto0@global:k init 120
g_blue_auto1@global:k init 0.3799999952
g_blue_auto2@global:k init 0
g_blue_auto3@global:k init 0
g_blue_auto4@global:k init 0.3684435785
g_blue_auto5@global:k init 0.0944136456
g_blue_auto6@global:k init 0.9395112991
g_blue_auto7@global:k init 0

opcode waveseq_preposc, kkkkkk, iKKK

  waveseqtab:i, oscTableStart:k, durUnit:k, osc2fadenum:k xin

  osc1table:k = table:k(oscTableStart, waveseqtab)
  osc1table_sr:k = table:k(oscTableStart + 1, waveseqtab)
  osc1amp:k = table:k(oscTableStart + 2, waveseqtab)
  osc1fadenum:k = table:k(oscTableStart + 4, waveseqtab)
  osc1repeat:k = table:k(oscTableStart + 5, waveseqtab)

  osc1repeat = osc2fadenum + osc1repeat
  osc1fadeStart:k = osc1repeat - osc1fadenum

  osc1repeat = int(osc1repeat * durUnit)
  osc1fadeStart = int(osc1fadeStart * durUnit)

  xout osc1table, osc1table_sr, osc1amp, osc1fadenum, osc1repeat, osc1fadeStart

endop
opcode waveseq, a, KiO

  freq:k, waveseqtab:i, ktempo:k xin

  setksmps 1

  SubTableSize:i = 6
  oscTableStart:i = 5
  numwaves:i = table:i(0, waveseqtab)

  playmode:i = table:i(1, waveseqtab)
  playincr:k init 1

  startwave:i = table:i(2, waveseqtab)
  loopstart:i = table:i(3, waveseqtab)
  loopend:i = table:i(4, waveseqtab)

  waveindex:k init startwave
  xfade:k init 0

  osc1active:k init 1
  osc1table:k init 0
  osc1amp:k init 1
  osc1table_sr:k init 0
  osc1index:k init 0
  osc1kcnt:k init 0
  osc1repeat:k init 0
  osc1fadenum:k init 0
  osc1fadeStart:k init 0

  osc2active:k init 0
  osc2table:k init 0
  osc2amp:k init 1
  osc2table_sr:k init 0
  osc2index:k init 0
  osc2kcnt:k init 0
  osc2repeat:k init 0
  osc2fadenum:k init 0
  osc2fadeStart:k init 0

  fadeval:k init 0

  firstwave:k init 1

  aout:a init 0

  if (ktempo > 0) then

  durUnit:k = ((60 / ktempo) / 24) * kr
  else
  durUnit = 0.024 * kr
  endif

  if (firstwave == 1) then

  osc1table, osc1table_sr, osc1amp, osc1fadenum, osc1repeat, osc1fadeStart waveseq_preposc waveseqtab, oscTableStart + (startwave * SubTableSize), durUnit, 0

  firstwave = 0
  else
  aout init 0
  endif

  incr:k = freq * (1 / sr)

  // kcount = 0

  // until(kcount >= ksmps) do

  if (osc1active == 1) then

  osc1kcnt = osc1kcnt + 1

  if (osc1table_sr == 0) then

  a1:a = tablexkt(osc1index, osc1table, 0, 4, 1, 0, 1)

  osc1index = osc1index + incr

  if (osc1index > 1.0) then
  osc1index = osc1index - 1.0
  endif
  else
  if (osc1table_sr > 0) then

  a1 = tablexkt(osc1index, osc1table, 0, 4, 0, 0, 0)
  else
  a1 = tablexkt(osc1index, osc1table, 0, 4, 0, 0, 1)
  endif

  osc1index = osc1index + (abs(osc1table_sr) / sr)

  endif

  if (osc1kcnt == osc1fadeStart) then

  osc2active = 1
  osc2kcnt = 0

  waveindex = waveindex + playincr

  if (waveindex > loopend) then
  if (playmode == 1) then
  playincr = -1
  waveindex = waveindex - 2
  else
  waveindex = loopstart
  endif
  elseif (waveindex < loopstart) then
  playincr = 1
  waveindex = loopstart + 1
  endif

  tabStart:k = SubTableSize * waveindex + oscTableStart

  osc2table, osc2table_sr, osc2amp, osc2fadenum, osc2repeat, osc2fadeStart waveseq_preposc waveseqtab, tabStart, durUnit, osc1fadenum
  osc2index = 0
  endif

  if (osc1kcnt >= osc1fadeStart) then
  fadeval = (osc1kcnt - osc1fadeStart) / (osc1fadenum * durUnit)
  endif

  if (osc1kcnt >= osc1repeat) then
  osc1active = 0
  fadeval = 1
  endif

  else
  a1 = 0
  endif

  if (osc2active == 1) then

  if (osc2table_sr == 0) then

  a2:a = tablexkt(osc2index, osc2table, 0, 4, 1, 0, 1)
  osc2index = osc2index + incr

  if (osc2index > 1.0) then
  osc2index = osc2index - 1.0
  endif
  else
  if (osc2table_sr > 0) then
  a2 = tablexkt(osc2index, osc2table, 0, 4, 0, 0, 0)
  else
  a2 = tablexkt(osc2index, osc2table, 0, 4, 0, 0, 1)
  endif

  osc2index = osc2index + ksmps * (abs(osc2table_sr) / sr)
  endif

  osc2kcnt = osc2kcnt + 1

  if (osc2kcnt == osc2fadeStart) then

  osc1active = 1
  osc1kcnt = 0

  waveindex = waveindex + playincr

  if (waveindex > loopend) then
  if (playmode == 1) then
  playincr = -1
  waveindex = waveindex - 2
  else
  waveindex = loopstart
  endif
  elseif (waveindex < loopstart) then
  playincr = 1
  waveindex = loopstart + 1
  endif

  tabStart = SubTableSize * waveindex + oscTableStart

  osc1table, osc1table_sr, osc1amp, osc1fadenum, osc1repeat, osc1fadeStart waveseq_preposc waveseqtab, tabStart, durUnit, osc2fadenum
  osc1index = 0
  endif

  if (osc2kcnt >= osc2fadeStart) then
  fadeval = 1 - ((osc2kcnt - osc2fadeStart) / (osc2fadenum * durUnit))
  endif

  if (osc2kcnt >= osc2repeat) then
  osc2active = 0
  fadeval = 0
  endif

  else

  a2 = 0
  endif

  aout = sum:a(a1 * osc1amp * (1 - fadeval), a2 * osc2amp * fadeval)

  xout aout

endop
opcode blueEffect0(in1:a, in2:a):(a, a)

  isin:i = ftgentmp(0, 0, 65537, 10, 1)

  levl:i = 0.3    // Output level
  idelay:i = 0.01 // Delay in ms
  dpth:i = 0.002  // Depth in ms
  imax:i = 0.25   // Maximum LFO rate
  imin:i = 0.5    // Minimum LFO rate
  wave:i = isin   // LFO waveform

  wet:k = g_blue_auto1

  ain:a = in1 + in2 * 0.5

  ain = ain * levl
  i01:i = rnd(imax)
  i02:i = rnd(imax)
  i03:i = rnd(imax)
  i04:i = rnd(imax)
  i05:i = rnd(imax)
  i06:i = rnd(imax)
  i07:i = rnd(imax)
  i08:i = rnd(imax)
  i09:i = rnd(imax)
  i10:i = rnd(imax)
  i11:i = rnd(imax)
  i12:i = rnd(imax)
  lfo01:a = oscil:a(dpth, i01 + imin, wave)
  lfo02:a = oscil:a(dpth, i02 + imin, wave, 0.08)
  lfo03:a = oscil:a(dpth, i03 + imin, wave, 0.17)
  lfo04:a = oscil:a(dpth, i04 + imin, wave, 0.25)
  lfo05:a = oscil:a(dpth, i05 + imin, wave, 0.33)
  lfo06:a = oscil:a(dpth, i06 + imin, wave, 0.42)
  lfo07:a = oscil:a(dpth, i07 + imin, wave, 0.50)
  lfo08:a = oscil:a(dpth, i08 + imin, wave, 0.58)
  lfo09:a = oscil:a(dpth, i09 + imin, wave, 0.67)
  lfo10:a = oscil:a(dpth, i10 + imin, wave, 0.75)
  lfo11:a = oscil:a(dpth, i11 + imin, wave, 0.83)
  lfo12:a = oscil:a(dpth, i12 + imin, wave, 0.92)
  temp:a delayr idelay + dpth + 0.1
  a01:a = deltapi(idelay + lfo01)
  a02:a = deltapi(idelay + lfo02)
  a03:a = deltapi(idelay + lfo03)
  a04:a = deltapi(idelay + lfo04)
  a05:a = deltapi(idelay + lfo05)
  a06:a = deltapi(idelay + lfo06)
  a07:a = deltapi(idelay + lfo07)
  a08:a = deltapi(idelay + lfo08)
  a09:a = deltapi(idelay + lfo09)
  a10:a = deltapi(idelay + lfo10)
  a11:a = deltapi(idelay + lfo11)
  a12:a = deltapi(idelay + lfo12)
  delayw ain
  chorusl:a = sum:a(a01, a02, a03, a04, a05, a06)
  chorusr:a = sum:a(a07, a08, a09, a10, a11, a12)

  out1:a = in1 * (1 - wet) + chorusl * wet
  out2:a = in2 * (1 - wet) + chorusr * wet

  xout out1, out2

endop
opcode blueEffect1(in1:a, in2:a):(a, a)

  rev1:a, rev2:a freeverb in1, in2, g_blue_auto6, g_blue_auto4, sr, 1
  out1:a = (rev1 * g_blue_auto5) + (in1 * (1 - g_blue_auto5))
  out2:a = (rev2 * g_blue_auto5) + (in2 * (1 - g_blue_auto5))

  xout out1, out2

endop

instr 1           // WaveSeq
  // num waves, forwards = 0 or b/f = 1, startWave, loop start, loop end

  // xfade (amount of overlap between end of this step and next), waveDuration

  xfade:i = 4
  wavedur:i = 12

  // itab1 ftgenonce 0, 0, 65536, 10, 1, 0, .5, 0, .25, .1, .0625
  // itab2 ftgenonce 0, 0, 65536, 10, 1, .5, .25, .125, .0625
  // itab3 ftgenonce 0, 0, 65536, 10, 1, 0, .5, 0, .125
  // iwaveseqtab ftgenonce 0, 0, -32, -2, 3, 1, 0, 2,  ; itab1, 65536,0, 1, 1, ixfade, iwavedur,  ; itab2, 65536, .9, 1, ixfade, iwavedur,  ; itab3, 65536, .8, 1, ixfade, iwavedur

  tab0:i = ftgenonce(0, 0, 65536, 10, 1, 0, 0.5, 0, 0.25, 0.05, 0.025, 0.01)
  tab1:i = ftgenonce(0, 0, 65536, 10, 1, 0.5, 0.25, 0.125, 0.0625)
  tab2:i = ftgenonce(0, 0, 65536, 10, 1, 0.4, 0.2, 0.1, 0.05)
  tab3:i = ftgenonce(0, 0, 65536, 10, 1, 0.3, 0.15, 0.075, 0.0375)
  tab_bass:i = ftgenonce(0, 0, -9512, 1, "BDRUM11.WAV", 0, 0, 0)
  tab_tom:i = ftgenonce(0, 0, -17600, 1, "TOM5.WAV", 0, 0, 0)
  tab_snare:i = ftgenonce(0, 0, -10947, 1, "SNARE11.WAV", 0, 0, 0)

  waveseqtab:i = ftgenonce(0, 0, -32, -2, 4, 1, 0, 1, 3, tab0, 0, 1, 1, 6, 12, tab1, 0, 1, 1, xfade, wavedur, tab2, 0, 0.9, 1, xfade, wavedur, tab3, 0, 0.8, 1, xfade, wavedur)

  // iwaveseqtab ftgenonce 0, 0, -32, -2, 3, 1, 0, 0, 2,  ; itab_bass, ftsr(itab_bass), 1, 1, ixfade, iwavedur,  ; itab_tom, ftsr(itab_tom), 2, 1, ixfade, iwavedur,  ; itab_snare, ftsr(itab_snare), 2, 1, ixfade, iwavedur

  pch:i = cps2pch(p4, 12)
  amp:i = ampdbfs(p5)

  env:k = linsegr:k(0, 0.05, 1, 0.05, 0.9, 0.4, 0)

  aout:a = waveseq(pch, waveseqtab, g_blue_auto0)

  aout = aout * env * amp

  aout = limit:a(aout, -1, 1)

  g_bluemix_1_0 = g_bluemix_1_0 + aout
  g_bluemix_1_1 = g_bluemix_1_1 + aout

endin

instr 2           // Blue Mixer Instrument
  g_bluemix_1_0, g_bluemix_1_1 blueEffect0 g_bluemix_1_0, g_bluemix_1_1
  tempdb:k = ampdb(g_blue_auto2)
  g_bluemix_1_0 = g_bluemix_1_0 * tempdb
  g_bluemix_1_1 = g_bluemix_1_1 * tempdb
  g_bluesub_Master_0 = sum:a(g_bluesub_Master_0, g_bluemix_1_0)
  g_bluesub_Master_1 = sum:a(g_bluesub_Master_1, g_bluemix_1_1)
  g_bluesub_Master_0, g_bluesub_Master_1 blueEffect1 g_bluesub_Master_0, g_bluesub_Master_1
  tempdb = ampdb(g_blue_auto7)
  g_bluesub_Master_0 = g_bluesub_Master_0 * tempdb
  g_bluesub_Master_1 = g_bluesub_Master_1 * tempdb
  outc g_bluesub_Master_0, g_bluesub_Master_1
  g_bluemix_1_0 = 0
  g_bluemix_1_1 = 0
  g_bluesub_Master_0 = 0
  g_bluesub_Master_1 = 0

endin
</CsInstruments>
<CsScore>
t 0 120.0

i 1 0.0 8  8.00 -12
i 2 0   11
e
</CsScore>
</CsoundSynthesizer>
