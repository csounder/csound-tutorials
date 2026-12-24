<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-one-delay-modern.csd: A String Is a Delay with Feedback
// Victor Lazzarini. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

instr 1
  ifr:i = cpspch(p4)
  amp:k = linseg:k(1, 1 / ifr, 0.001)
  sig:a = rand:a(amp)
  adp:a delayr 1
  tap:a = deltapi(1 / ifr)
  delayw sig + tap * 0.999
  outall tap * 0.5
endin
</CsInstruments>
<CsScore>
i 1 0 3 9.05
</CsScore>
</CsoundSynthesizer>
