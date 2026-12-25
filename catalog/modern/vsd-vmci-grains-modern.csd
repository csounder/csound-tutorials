<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// vsd-vmci-grains-modern.csd: VMCI: Clouds of Grains for the Keyboard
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

grate@global:k init 1
grep@global:k init 3
gspeed@global:k init 1
gglis@global:k init 0
gdur@global:k init 0.5
gatt@global:k init 0.3
gdec@global:k init 0.3
grev@global:k init 0.02
grpit@global:k init 0
grdur@global:k init 0
gphase@global:k init 0.05
grph@global:k init 0
goct@global:k init 0
gharm@global:k init 0
gdev@global:k init 1

ga1@global:a init 0
ga2@global:a init 0

instr 30          // the sliders of VMCI Plus
  rate:k init 1   // Playback rate (place in the scale table), 0 to 13.5
  rep:k init 3    // Grains per second (power of 2), 0.5 to 5
  speed:k init 1  // Speed through the sound, 0 to 2
  glis:k init 0   // Glissando of a grain (octaves), 0 to 1
  dur:k init 0.5  // Length of a grain (s), 0.01 to 2
  att:k init 0.3  // Attack of a grain, 0.07 to 1
  dec:k init 0.3  // Decay of a grain, 0.07 to 1
  rev:k init 0.02 // Reverb, 0 to 0.12
  rpit:k init 0   // Random pitch (octaves), 0 to 2
  rdur:k init 0   // Random length, 0 to 3
  phase:k init 0.05 // Distance between left and right, 0 to 0.2
  rph:k init 0    // Random place, 0 to 0.5
  oct:k init 0    // Octaviation, 0 to 3
  harm:k init 0   // Random harmonics, 0 to 8.5
  dev:k init 1    // Rate of the right side, 1 to 1.5
  grate = rate
  grep = rep
  gspeed = speed
  gglis = glis
  gdur = dur
  gatt = att
  gdec = dec
  grev = rev
  grpit = rpit
  grdur = rdur
  gphase = phase
  grph = rph
  goct = oct
  gharm = harm
  gdev = dev
endin

instr 1           // one cloud of grains for each key
  cps:i = cpsmidinn(p4)
  iamp:i = p5 / 127 * 0.25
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

instr 100         // the output with the reverb
  rev:a = tonex((ga1 + ga2) * grev, 3200, 3)
  rev = reverb2(rev, 9, 0.05)
  outs (ga1 + rev) * 3, (ga2 + rev) * 3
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
