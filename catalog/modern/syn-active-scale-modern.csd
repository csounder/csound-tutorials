<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-active-scale-modern.csd: Voices That Make Room
// Victor Lazzarini. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// by Victor Lazzarini 2008

instr 1
  scal:k = active:k(1)
  amp:k = port(1 / scal, 0.01)
  sig:a = oscili:a(amp, p4, 1)
  env:k = linseg:k(0, 0.1, 1, p3 - 0.2, 1, 0.1, 0)

  outall (sig * env) * 0.85
endin
</CsInstruments>
<CsScore>
i 1 0 10 440
i 1 1 3  220
i 1 2 5  350
i 1 4 3  700
</CsScore>
</CsoundSynthesizer>
