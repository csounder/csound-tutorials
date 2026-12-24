<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-random-delays-modern.csd: Spectral Delays by Chance
// Rory Walsh. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)

instr 1
  setksmps 1
  igain:i = 0.6

  fdb1:a init 0
  fdb2:a init 0
  fdb3:a init 0

  // asig inch 1
  sig:a = soundin("sp_hellorcb.aif")

  k1:k = phasor:k(0.5)

  del1:k = randi:k(1, 0.5, 0.2)
  del2:k = randi:k(1, 1, 0.4)
  del3:k = randi:k(1, 1.5, 0.5)

  fsig1:f = pvsanal(sig + fdb1, 1024, 512, 1024, 1)
  fsig2:f = pvsanal(sig + fdb2, 1024, 512, 1024, 1)
  fsig3:f = pvsanal(sig + fdb3, 1024, 512, 1024, 1)

  buf1:i, kt1:k pvsbuffer fsig1, 2
  buf2:i, kt1 pvsbuffer fsig2, 2
  buf3:i, kt1 pvsbuffer fsig3, 2

  han1:k init buf1
  han2:k init buf2
  han3:k init buf3

  fsb1:f = pvsbufread(k1 - del1, han1, 0, 2500)
  fsb2:f = pvsbufread(k1 - del2, han2, 2500, 7000)
  fsb3:f = pvsbufread(k1 - del3, han3, 7000, 18000)

  out1:a = pvsynth(fsb1)
  out2:a = pvsynth(fsb2)
  out3:a = pvsynth(fsb3)

  fdb1 = (fdb1 + out1) * igain
  fdb2 = (fdb2 + out2) * igain
  fdb3 = (fdb3 + out3) * igain

  Left:a = (fdb1 * del1) + (fdb2 * del2) + (fdb3 * del3)
  Right:a = (fdb1 * (1 - del1)) + (fdb2 * (1 - del2)) + (fdb3 * (1 - del3))
  outs Left * 0.81, Right * 0.81

endin
</CsInstruments>
<CsScore>
i 1 0 30
</CsScore>
</CsoundSynthesizer>
