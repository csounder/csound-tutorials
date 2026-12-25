<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// knk-deep-gong-modern.csd: Gong
// Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

grvL@global:a init 0
grvR@global:a init 0

g_sine@global:i = ftgen(0, 0, 16384, 10, 1)

// ; Sean Costello's Gong.
opcode gong, aa, ijjjj
  amp:i, pit0:i, f10:i, f20:i, timbfn:i xin
  setksmps 1
  pit:i = pit0
  if1:i = f10
  if2:i = f20
  pit = (pit == -1 ? 127 : pit)
  if1 = (if1 == -1 ? 50 : if1)
  if2 = (if2 == -1 ? 277 : if2)

  filt1:a init 0
  filt2:a init 0
  filt3:a init 0
  filt4:a init 0
  adel1:a init 0
  adel2:a init 0
  adel3:a init 0
  adel4:a init 0
  alimit1:a init 0
  alimit2:a init 0
  alimit3:a init 0
  alimit4:a init 0
  limita:a init 0
  limitb:a init 0
  limitc:a init 0
  limitd:a init 0

  anoise:a = a(0)
  ipi:i = 3.141592654
  idel1:i = 1 / pit
  looptime:i = idel1 * 3
  idel2:i = 1 / pit * 2.25
  idel3:i = 1 / pit * 3.616
  idel4:i = 1 / pit * 5.06

  pitchmod:i = 0
  dur:i = 3

  ilimit1:i = (1 - ipi * if1 / sr) / (1 + ipi * if1 / sr)
  ilimit2:i = (1 - ipi * if2 / sr) / (1 + ipi * if2 / sr)
  // "strike" the gong.
  randenv:k = linseg:k(1, looptime, 1, 0, 0, dur - looptime, 0)

  anoise = oscili:a(randenv * 1.2, pit, timbfn)  // try gi_cosine for a harsh attack
  igain:i = 0.999 * 0.70710678117                // gain of reverb

  k1:k = randi:k(0.001, 3.1, 0.06)
  k2:k = randi:k(0.0011, 3.5, 0.9)
  k3:k = randi:k(0.0017, 1.11, 0.7)
  k4:k = randi:k(0.0006, 3.973, 0.3)

  dum1:a delayr 1
  del1a:a = deltap3(idel1 + k1 * pitchmod)
  delayw anoise + filt2 + filt3

  kdel1:k = downsamp(del1a)
  if kdel1 < 0 goto or
  klimit1:k = ilimit1
  goto next
or:
  klimit1 = ilimit2
next:
  ax1:a = delay1(del1a)
  adel1 = klimit1 * (del1a + adel1) - ax1

  // Repeat the above for the next 3 delay lines.
  dum2:a delayr 1
  del2a:a = deltap3(idel2 + k2 * pitchmod)
  delayw anoise - filt1 - filt4

  kdel2:k = downsamp(del2a)
  if kdel2 < 0 goto or2
  klimit2:k = ilimit1
  goto next2
or2:
  klimit2 = ilimit2
next2:
  ax2:a = delay1(del2a)
  adel2 = klimit2 * (del2a + adel2) - ax2

  dum3:a delayr 1
  del3a:a = deltap3(idel3 + k3 * pitchmod)
  delayw anoise + filt1 - filt4

  kdel3:k = downsamp(del3a)
  if kdel3 < 0 goto or3
  klimit3:k = ilimit1
  goto next3
or3:
  klimit3 = ilimit2
next3:
  ax3:a = delay1(del3a)
  adel3 = klimit3 * (del3a + adel3) - ax3

  dum4:a delayr 1
  del4a:a = deltap3(idel4 + k4 * pitchmod)
  delayw anoise + filt2 - filt3

  kdel4:k = downsamp(del4a)
  if kdel4 < 0 goto or4
  klimit4:k = ilimit1
  goto next4
or4:
  klimit4 = ilimit2
next4:
  ax4:a = delay1(del4a)
  adel4 = klimit4 * (del4a + adel4) - ax4

  filt1 = tone(adel1 * igain, 20000)
  filt2 = tone(adel2 * igain, 20000)
  filt3 = tone(adel3 * igain, 20000)
  filt4 = tone(adel4 * igain, 20000)

  outl:a = (filt1 + filt3) * amp
  outr:a = (filt2 + filt4) * amp

  outl = dcblock(outl)
  outr = dcblock(outr)

  xout outl, outr
endop

instr 1
  cps:i = cpsmidinn(p4)
  amp:i = p5 / 127 * 0.4

  send:k init 0.15                               // Reverb, 0 to 1
  aL:a, aR:a gong amp, cps, -1, -1, g_sine
  outs aL, aR
  grvL = grvL + aL * send
  grvR = grvR + aR * send
endin

instr 99                                         // a hall for all the notes
  aL:a, aR:a reverbsc grvL, grvR, 0.8, 9000
  outs aL, aR
  clear grvL, grvR
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0   2    48 90
i 1  1   2    48 75
i 1  1.5 2    55 85
i 1  2   2    48 80
i 1  3   2    43 100
i 1  3.5 2    48 90
i 1  4   2    52 75
i 1  4.5 2    55 85
i 1  5   3    60 80
i 1  6   5    36 100
i 99 0   13.5
e
</CsScore>
</CsoundSynthesizer>
