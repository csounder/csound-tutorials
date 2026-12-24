<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syn-bqrez.csd: A Filter with a Loud Peak
; Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
; Use a nice sawtooth waveform.
asig      vco       16000, 220, 1

; Vary the filter-cutoff frequency from .2 to 2 KHz.
kfco      line      200, p3, 2000

; Set the resonance amount.
kres      init      0.99

a1        bqrez     asig, kfco, kres

          outall    a1/37236
          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1

i 1 0 3
e
</CsScore>
</CsoundSynthesizer>
