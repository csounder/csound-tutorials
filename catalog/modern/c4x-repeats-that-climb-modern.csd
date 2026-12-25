<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// c4x-repeats-that-climb-modern.csd: Every Repeat a Little Higher
// Michael Johnson. From The Csound Catalog: Csound for Live: More Devices. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gdel1@global:a init 0
gdel2@global:a init 0

instr 10

  gfeedback@global:k init 0.7   // Feedback, 0 to 0.95
  glength@global:k init 350     // Delay in ms, 50 to 2000

  gdel@global:k = portk(glength * 0.001, 0.05)
  gfiltcf@global:k init 4000    // Cutoff, 500 to 12000
  gpitchoff@global:k init 0.03  // Pitch of each repeat, -0.5 to 0.5
  gmodatten@global:k init 0.01  // Wobble, 0 to 0.1
  gmodfreq@global:k init 2      // Speed of the wobble, 0.1 to 10
  gstereo@global:k init 10      // Width, 0 to 50
  gwidth@global:k = gstereo * 0.001
  gmix@global:k init 0.6        // Mix, 0 to 1

endin

instr 1                         // inputs

  aL:a = diskin2:a("fox.wav", 1, 0, 0) // the sound that goes in
  aR:a = aL

  gdel1 = gdel1 + aL
  gdel2 = gdel2 + aR

  outs (aL * (1 - gmix)) * 0.85, (aR * (1 - gmix)) * 0.85

endin

instr 2

  fbL:k = gfeedback
  del1:a delayr 10
  dt1:a = deltap(gdel + gwidth)
  fsig1:f = pvsanal(dt1, 1024, 128, 1024, 0)
  mod1:k = lfo:k(gmodatten, gmodfreq)
  dt1 = pvsadsyn(fsig1, 128, 1.0 + mod1 + gpitchoff)
  dt1 = lpf18(dt1, gfiltcf, 0.15, 0.05)
  dt1 = butterhp(dt1, 120)
  delayL:a = gdel1 + (dt1 * 0.9) * fbL

  delayw delayL

  clear gdel1

  fbR:k = gfeedback
  del2:a delayr 10
  dt2:a = deltap(gdel - gwidth)
  fsig2:f = pvsanal(dt2, 1024, 128, 1024, 0)
  mod2:k = lfo:k(gmodatten, gmodfreq)
  dt2 = pvsadsyn(fsig2, 128, 1.0 + mod2 + gpitchoff)
  dt2 = lpf18(dt2, gfiltcf, 0.15, 0.05)
  dt2 = butterhp(dt2, 120)
  adelayR:a = gdel2 + (dt2 * 0.9) * fbR

  delayw adelayR

  outs (delayL * gmix) * 0.85, (adelayR * gmix) * 0.85

  clear gdel2

endin
</CsInstruments>
<CsScore>
i 10 0 16
i 1  0 16
i 2  0 16
e
</CsScore>
</CsoundSynthesizer>
