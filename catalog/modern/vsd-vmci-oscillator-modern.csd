<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// vsd-vmci-oscillator-modern.csd: VMCI: One Oscillator, Twelve Vibratos
// Gabriel Maldonado. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Modern (Csound 7) style.
// From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab850@global:i = ftgen(850, 0, 513, 10, 1)
Tab851@global:i = ftgen(851, 0, 513, 7, 1, 511, -1)
Tab852@global:i = ftgen(852, 0, 513, 7, -1, 511, 1)
Tab853@global:i = ftgen(853, 0, 513, 7, 0, 128, 1, 256, -1, 128, 0)
Tab854@global:i = ftgen(854, 0, 513, 7, 1, 256, -1, 255, 0)
Tab855@global:i = ftgen(855, 0, 513, 7, 0, 170, 0, 0, 1, 170, 1, 0, -1, 170, -1, 0, 0)
Tab856@global:i = ftgen(856, 0, 513, 7, 0, 128, 0, 0, 1, 128, 1, 0, 0, 128, 0, 0, -1, 128, -1, 0, 0)
Tab857@global:i = ftgen(857, 0, 513, 7, 1, 128, 1, 0, 0, 128, 0, 0, -1, 128, -1, 0, 0, 128, 0)
Tab858@global:i = ftgen(858, 0, 513, 7, -1, 128, -1, 0, 0, 128, 0, 0, 1, 128, 1, 0, 0, 128, 0)
Tab859@global:i = ftgen(859, 0, 513, 7, 0, 128, 0, 0, 5, 128, 5, 0, 7, 128, 7, 0, 12, 128, 12)
Tab860@global:i = ftgen(860, 0, 513, 7, 12, 128, 12, 0, 5, 128, 5, 0, 7, 128, 7, 0, 0, 128, 0)
Tab861@global:i = ftgen(861, 0, 513, 7, -1, 90, -1, 38, 0, 90, 0, 38, 1, 90, 1, 38, 0, 90, 0, 38, -1)
Tab995@global:i = ftgen(995, 0, 1024, 10, 1, 0, .5, 0, 0, 0, 0, .1, 0, .1, 0, .1, 0, .1, 0, .1, 0, .05, 0, .05)
Tab999@global:i = ftgen(999, 0, 1024, 10, 1, 0, .2, 0, 0, 0, 0, .1, 0, .05)
Tab916@global:i = ftgen(916, 0, 128, -17, 0, 994, 60, 995, 79, 999)

gatt@global:k init 0.02
gdec@global:k init 0.3
glev@global:k init 0.4
gvamp@global:k init 0.03
gvfr@global:k init 5
gvtab@global:k init 850
gdlev@global:k init 0.4
gdfb@global:k init 0.5
gdtim@global:k init 300

gout@global:a init 0
gdel@global:a init 0

instr 30           // the sliders of VMCI Plus
  att:k init 0.02  // Attack (s), 0.003 to 1.5
  dec:k init 0.3   // Decay (s), 0.05 to 1
  lev:k init 0.4   // Level after the decay, 0.05 to 1
  vamp:k init 0.03 // Vibrato (octaves), 0 to 1
  vfr:k init 5     // Vibrato (Hz), 0.1 to 8
  vtab:k init 850  // Vibrato table, 850 to 861
  dlev:k init 0.4  // Delay, 0 to 1
  dfb:k init 0.5   // Delay feedback, 0 to 0.95
  dtim:k init 300  // Delay time (ms), 10 to 1000
  gatt = att
  gdec = dec
  glev = lev
  gvamp = vamp
  gvfr = vfr
  gvtab = vtab
  gdlev = dlev
  gdfb = dfb
  gdtim = dtim
endin

instr 1            // one oscillator: the key chooses the waveform, and a table shapes the vibrato
  cps:i = cpsmidinn(p4)
  amp:i = p5 / 127 * 0.3
  kenv:k = linenr:k(amp, 0, 0.3, 0.03)
  aenv:a = expsega(0.01, i(gatt), 1, i(gdec), i(glev), 6, 0.01)
  ifn:i = table:i(p4, 916)
  vib:k = oscili:k(gvamp, gvfr, i(gvtab))
  a1:a = oscili:a(kenv * aenv, cps * powoftwo(vib), ifn)
  gout = gout + a1
  gdel = gdel + a1 * gdlev
endin

instr 2            // the delay
  a1:a init 0
  a1 = vdelay(gdel + a1 * gdfb, gdtim, 1200)
  outs (gout + a1) * 2.4, (gout + a1) * 2.4
  gout = 0
  gdel = 0
endin
</CsInstruments>
<CsScore>
f 994 0 1024 10 1 0 .5 0 0 0 0 .1 0 .1 0 .1 0 .1 0 .1 0 .05 0 .05 0 .05 0 .05 0 0 0 0 0 .1 0 .1 0 0
    0 .1 0 .1 0 0 0 0 0 .1 0 .1
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0  3  60 90
i 1  3  3  67 80
i 1  6  4  55 95
i 1  10 3  64 85
i 1  13 3  72 75
i 1  13 6  48 95
i 30 0  24
i 2  0  24
e
</CsScore>
</CsoundSynthesizer>
