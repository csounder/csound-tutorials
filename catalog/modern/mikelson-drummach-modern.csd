<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-drummach-modern.csd: Drum Machine in One Note
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 7, 1, 1024, 1)
Tab21@global:i = ftgen(21, 0, 8, -2, 1, 1, 1, 1, 1, 1, 1, 1)
Tab25@global:i = ftgen(25, 0, 8, -2, 4, 1, 1, 2, 4, 1, 1, 2)
Tab29@global:i = ftgen(29, 0, 8, -2, 4, 1, 1, 1, 1, 4, 2, 2)
Tab22@global:i = ftgen(22, 0, 8, -2, 0, 1, 0, 1, 2, 1, 0, 1)
Tab26@global:i = ftgen(26, 0, 8, -2, 4, 3, 3, 2, 4, 2, 3, 4)
Tab30@global:i = ftgen(30, 0, 8, -2, 4, 2, 1, 5, 4, 5, 5, 4)
Tab23@global:i = ftgen(23, 0, 8, -2, 1, 0, 1, 0, 1, 0, 1, 1)
Tab24@global:i = ftgen(24, 0, 8, -2, 0, 1, 0, 1, 1, 1, 1, 0)
Tab27@global:i = ftgen(27, 0, 8, -2, 1, 0, 1, 1, 0, 1, 1, 0)
Tab28@global:i = ftgen(28, 0, 8, -2, 0, 1, 0, 0, 1, 1, 0, 1)
Tab31@global:i = ftgen(31, 0, 8, -2, 0, 0, 0, 0, 0, 1, 1, 0)
Tab32@global:i = ftgen(32, 0, 8, -2, 1, 1, 1, 1, 1, 0, 1, 1)

// drum machine
instr 1

  step:k init 0

  // sequencer section
loop1:
  // read all of the table values.
  dur:k = table:k(step, p5)
  drnum:k = table:k(step, p6)
  left:k = table:k(step, p7)
  right:k = table:k(step, p8)

  dur1:k = dur / 8  // make the step smaller.

  // all of the envelopes want to be outside of the if for some reason.
  ampenv1:k = linseg:k(0, 0.01, p4 / 2, 0.04, 0, 0.01, 0)
  ampenv2:k = expseg:k(0.0001, 0.01, p4, 0.04, 0.01)
  freqenv:k = expseg:k(50, 0.01, 200, 0.08, 50)
  ampenv3:k = expseg:k(0.0001, 0.01, p4 * 2, 0.08, 0.01)
  ampenv4:k = linseg:k(0, 0.001, 1, i(dur1) - 0.021, 1, 0.02, 0)
  freqenv51:k = expseg:k(50, 0.01, 200, 0.08, 50)
  freqenv52:k = linseg:k(150, 0.01, 1000, 0.08, 250, 0.01, 250)
  ampenv5:k = linseg:k(0, 0.01, p4, 0.08, 0, 0.01, 0)
  ptchenv:k = linseg:k(100, 0.01, 300, 0.2, 200, 0.01, 200)

  ampenv61:k = expseg:k(0.01, 0.01, p4, 0.2, p4 / 100, 0.1, 0.001)
  ampenv62:k = linseg:k(1, 0.1, 10, 0.1, 0.5, 0.01, 1)

  // some of the signal generators must be outside of the if's
  sig4:a = pluck(p4 / 2, ptchenv, 50, 2, 4, 0.8, 3)
  sig5:a = foscil(ampenv61, 30, 1, 6.726, ampenv62, 1)

  // switch between the different drums
  if (drnum != 0) goto next1
  // hihat
  aout:a = rand:a(ampenv1)
  goto endswitch

next1:
  if (drnum != 1) goto next2
  // dumb drum
  sig:a = rand:a(ampenv2)
  filt:a = reson(sig, 1000, 100)
  aout = balance(filt, sig)
  goto endswitch

next2:
  if (drnum != 2) goto next3
  // dumb bass drum
  sig = rand:a(ampenv3)
  filt = reson(sig, freqenv, freqenv / 8)
  aout = balance(filt, sig)
  goto endswitch

next3:
  if (drnum != 3) goto next4
  // ks snare
  aout = ampenv4 * sig4
  goto endswitch

next4:
  if (drnum != 4) goto next5
  // sorta cool knock sweep drum
  sig = rand:a(ampenv5)
  filt1:a = reson(sig, freqenv51, freqenv51 / 8)
  filt2:a = reson(sig, freqenv52, freqenv52 / 4)
  out1:a = balance(filt1, sig)
  out2:a = balance(filt2, sig)
  aout = (out1 + out2) / 2
  goto endswitch

next5:
  if (drnum != 5) goto endswitch
  // FM metal boink drum
  aout = sig5

endswitch:
  // when the time runs out go to the next step of the sequence and reinitialize the envelopes.
  timout 0, i(dur1), cont1
  step = frac((step + 1) / 8) * 8
  reinit loop1

cont1:

  outs (aout * left) / 32768, (aout * right) / 32768

endin

// figure out your drums down here.  then move envelopes into the envelope
// section and the rest into the switch section of the drum machine.
instr 2

  // dumb drum 1
  ampenv:k = expseg:k(0.0001, 0.01, p4, 0.04, 0.01)
  sig:a = rand:a(ampenv)
  filt:a = reson(sig, 1000, 100)
  aout:a = balance(filt, sig)
  outs aout / 32768, aout / 32768

endin

instr 3

  // dumb bass drum
  freqenv:k = expseg:k(50, 0.01, 200, 0.08, 50)
  ampenv:k = expseg:k(0.0001, 0.01, p4, 0.08, 0.01)
  sig:a = rand:a(ampenv)
  filt:a = reson(sig, freqenv, freqenv / 8)
  aout:a = balance(filt, sig)
  outs aout / 32768, aout / 32768

endin

instr 4

  // ks snare drum
  ampenv4:k = linseg:k(0, 0.001, 1, p3 - 0.021, 1, 0.02, 0)
  ptchenv:k = linseg:k(100, 0.01, 300, 0.2, 200, 0.01, 200)
  sig:a = pluck(p4, ptchenv, 50, 2, 4, 0.8, 3)
  aout:a = ampenv4 * sig
  outs aout / 32768, aout / 32768

endin

instr 5

  // sorta cool knock sweep drum
  freqenv41:k = expseg:k(50, 0.01, 200, 0.08, 50)
  freqenv42:k = linseg:k(150, 0.01, 1000, 0.08, 250)
  ampenv4:k = linseg:k(0, 0.01, p4, 0.08, 0, 0.01, 0)
  sig:a = rand:a(ampenv4)
  filt1:a = reson(sig, freqenv41, freqenv41 / 8)
  filt2:a = reson(sig, freqenv42, freqenv42 / 4)
  out1:a = balance(filt1, sig)
  out2:a = balance(filt2, sig)
  outs ((out1 + out2) / 2) / 32768, ((out1 + out2) / 2) / 32768

endin

instr 6

  // FM metal boink drum
  ampenv61:k = expseg:k(0.01, 0.01, p4, 0.2, p4 / 100, 0.1, 0.001)
  ampenv62:k = linseg:k(1, 0.1, 10, 0.1, 0.5, 0.01, 1)

  sig:a = foscil(ampenv61, 30, 1, 6.726, ampenv62, 1)
  outs sig / 32768, sig / 32768

endin
</CsInstruments>
<CsScore>
// Duration

// Drums : 0=HiHat, 1=Tap, 2=Bass, 3=KS Snare, 4=Sweep, 5=FMBoink

// Panning

//   Sta  Dur Amp        Tables
// Dur Drum PanL PanR
i 1 0 6 8000 21 22 23 24
i 1 0 6 8000 25 26 27 28
i 1 0 6 8000 29 30 31 32

// i2 .2  .2   20000
// i2 +   .2   20000

// i6 0  .1   20000
// i6 +  .2   20000

// i4 0 1 10000
</CsScore>
</CsoundSynthesizer>
