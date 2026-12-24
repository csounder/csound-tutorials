<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-4-ways-to-make-curves-modern.csd: Four Ways to Climb
// Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1, 0.9, 0.8, 0.1, 0.7, 0.6, 0.1, 0.5, 0.4, 0.1, 0.3, 0.2, 0.1)

// Test of pitch scaling

instr 1

  // a ramp for linear control
  ramp:k = line:k(0, p3, 1)

  frqmin:k init 60
  frqmax:k init 960

  // for linear rise
  frq:k = (frqmax - frqmin) * ramp + frqmin

  // play a linear ramp ( not adjusted for pitch )
  sig:a = oscil:a(1, frq, 1)

  // declick env
  ampenv:a = linseg:a(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0)

  sigout:a = sig * ampenv * 0.61

  outall sigout

endin

instr 2

  // a ramp for linear control
  ramp:k = expon:k(0.001, p3, 1)

  frqmin:k init 60
  frqmax:k init 960

  // for linear rise up the exponential ramp
  frq:k = (frqmax - frqmin) * ramp + frqmin

  // play a linear ramp ( not adjusted for pitch )
  sig:a = oscil:a(1, frq, 1)

  // declick env
  ampenv:a = linseg:a(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0)

  sigout:a = sig * ampenv * 0.61

  outall sigout

endin

instr 3

  // a ramp for linear control
  ramp:k = line:k(0, p3, 1)

  frqmin:k init 60
  frqmax:k init 960

  // pitch scaled rise up the linear ramp

  // kramp
  // formula is: ( max/min ) X min

  frq:k = ((frqmax / frqmin)^ramp) * frqmin

  // printks "kfrq at 0.5 is:  %5.0f \\n", 0.1, kfrq

  // play a linear ramp ( not adjusted for pitch )
  sig:a = oscil:a(1, frq, 1)

  // declick env
  ampenv:a = linseg:a(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0)

  sigout:a = sig * ampenv * 0.458

  outall sigout

endin

instr 4

  // a ramp for expon control
  ramp:k = expon:k(0.001, p3, 1)

  frqmin:k init 60
  frqmax:k init 960

  // pitch scaled rise up the exponential ramp

  // kramp
  // formula is: ( max/min ) X min

  frq:k = ((frqmax / frqmin)^ramp) * frqmin

  // printks "kfrq at 0.5 is:  %5.0f \\n", 0.1, kfrq

  // play a linear ramp ( not adjusted for pitch )
  sig:a = oscil:a(1, frq, 1)

  // declick env
  ampenv:a = linseg:a(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0)

  sigout:a = sig * ampenv * 0.458

  outall sigout

endin
</CsInstruments>
<CsScore>
// an additive wave

// play for 4 sec
i 1 0  4
i 2 5  4
i 3 10 4
i 4 15 4

e
</CsScore>
</CsoundSynthesizer>
