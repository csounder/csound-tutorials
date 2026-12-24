<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-tap-modern.csd: A Sound Passes the Listener
// MIT, examples from the class. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

instr 1
  source:a = buzz(1, 440, 20, 1)
  time:a = linseg:a(1, p3 / 2, 0.01, p3 / 2, 1)  // trace a distance in secs
  mpfac:a = 1 / time / time                      // and calc an amp factor
  dump:a delayr 1
  move:a = deltapi(time)                         // move sound source past
  delayw source                                  // the listener
  outall (move * mpfac) / 10923
endin
</CsInstruments>
<CsScore>
// f1 0 8192 10 1
i 1 0 5
e
</CsScore>
</CsoundSynthesizer>
