<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// vsd-vmci-grains-strings-modern.csd: VMCI: Grains Play Two Strings
// Gabriel Maldonado. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Modern (Csound 7) style.
// From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 262144, 1, "fox.wav", 0, 0, 1)
Tab101@global:i = ftgen(101, 0, 8192, 19, .5, 1, 270, 1)  // the slope of the grains
Tab102@global:i = ftgen(102, 0, 32, -2, 1, 1.25, 1.5, 1.75, 2, 2.5, 3, 3.5, 4)  // ratios for the random harmonics
Tab151@global:i = ftgen(151, 0, 32, -2, .5, 1, .625, .75, .875, 1, 1.125, 1.25, 1.375, 1.5, 1.625, 1.75, 1.875, 2)  // playback rates
Tab150@global:i = ftgen(150, 0, 64, -2, 2, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32)

grate@global:k init 1
grep@global:k init 2
gspeed@global:k init 1
gdur@global:k init 0.5
gatt@global:k init 0.3
gdec@global:k init 0.3
grev@global:k init 0.02
grpit@global:k init 0
grdur@global:k init 0
gphase@global:k init 0.05
grph@global:k init 0
gharm@global:k init 0
gkwg@global:k init 12
gper@global:k init 0.5
gkfb@global:k init 0.9
gcutw@global:k init 9000
gexc@global:k init 2000

goct@global:k init 0
gdev@global:k init 1
gglis@global:k init 0
ga1@global:a init 0
ga2@global:a init 0

instr 30           // the sliders of VMCI Plus
  rate:k init 1    // Playback rate (place in the scale table), 0 to 13.5
  rep:k init 2     // Grains per second (power of 2), 0.5 to 5
  speed:k init 1   // Speed through the sound, 0 to 2
  dur:k init 0.5   // Length of a grain (s), 0.01 to 2
  att:k init 0.3   // Attack of a grain, 0.07 to 1
  dec:k init 0.3   // Decay of a grain, 0.07 to 1
  rev:k init 0.02  // Reverb, 0 to 0.12
  rpit:k init 0    // Random pitch (octaves), 0 to 2
  rdur:k init 0    // Random length, 0 to 3
  phase:k init 0.05 // Distance between left and right, 0 to 0.2
  rph:k init 0     // Random place, 0 to 0.5
  harm:k init 0    // Random harmonics, 0 to 8.5
  kwg:k init 12    // Range of the random harmonics, 0 to 32.5
  per:k init 0.5   // Time of one note (s), 0.1 to 4
  kfb:k init 0.9   // Feedback, 0 to 0.98
  cutw:k init 9000 // Filter of the string (Hz), 300 to 20000
  exc:k init 2000  // Filter of the grains (Hz), 100 to 10000
  grate = rate
  grep = rep
  gspeed = speed
  gdur = dur
  gatt = att
  gdec = dec
  grev = rev
  grpit = rpit
  grdur = rdur
  gphase = phase
  grph = rph
  gharm = harm
  gkwg = kwg
  gper = per
  gkfb = kfb
  gcutw = cutw
  gexc = exc
endin

instr 1            // one cloud of grains for each key
  cps:i = cpsmidinn(p4)
  iamp:i = p5 / 127 * 0.2
  len:i = nsamp(1)
  memlen:i = ftlen(1)
  lnDmem:i = len / memlen
  fsr:i = ftsr(1) / sr
  srDmem:i = sr / memlen
  srDdur:i = ftsr(1) / len
  rh1:k = linrand:k(gharm)
  rh2:k = linrand:k(gharm)
  rh1 = table:k(rh1, 102)
  rh2 = table:k(rh2, 102)
  form:k = table:k(grate, 151)
  form = cps / 261.6256 * form * srDmem * fsr
  rp1:k = trirand:k(grpit)
  rp2:k = trirand:k(grpit)
  form1:k = form * powoftwo(rp1) * rh1
  form2:k = form * powoftwo(rp2) * rh2
  fund:k = powoftwo(grep)
  rndph:k = linrand:k(grph)
  ph1:k = phasor:k(gspeed * srDdur)
  ph2:k = phasor:k(gspeed * srDdur, i(gphase))
  ph1 = wrap:k((ph1 + rndph) * lnDmem, 0, lnDmem)
  ph2 = wrap:k((ph2 + rndph) * lnDmem, 0, lnDmem)
  rndd:k = linrand:k(grdur)
  dur:k = (1 + rndd) * gdur
  kamp:k = linenr:k(iamp, 0.01, 0.1, 0.03)
  a1:a = fof2(kamp, fund, form1, goct, 0, dur * gatt, dur, dur * gdec, 100, 1, 101, 3600, ph1, gglis)
  a2:a = fof2(kamp, fund * gdev, form2, goct, 0, dur * gatt, dur, dur * gdec, 100, 1, 101, 3600, ph2, gglis)
  ga1 = ga1 + a1
  ga2 = ga2 + a2
endin

instr 100          // the grains excite two waveguides that jump between the harmonics of a low tone
  kx1:k = randh:k(gkwg, 1 / gper)
  kx2:k = randh:k(gkwg, 1 / gper, 0.12345)
  kc1:k = table:k(abs(kx1), 150)
  kc2:k = table:k(abs(kx2), 150)
  kc1 = tonek(kc1, 13)
  kc2 = tonek(kc2, 13)
  cps1:a = interp(kc1 * 30.5)
  cps2:a = interp(kc2 * 30.5)
  a1:a = butterlp(ga1, gexc)
  a2:a = butterlp(ga2, gexc)
  a1 = wguide1(a1, cps1, gcutw, gkfb)
  a2 = wguide1(a2, cps2, gcutw, gkfb)
  rev:a = tonex((a1 + a2) * grev, 8000, 2)
  rev = reverb2(rev, 9, 0.05)
  outs (a1 + rev) * 2.3, (a2 + rev) * 2.3
  ga1 = 0
  ga2 = 0
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1   0  3  60 90
i 1   3  3  67 80
i 1   6  4  55 95
i 1   10 3  64 85
i 1   13 3  72 75
i 1   13 6  48 95
i 30  0  24
i 100 0  24
e
</CsScore>
</CsoundSynthesizer>
