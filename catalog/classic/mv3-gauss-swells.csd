<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-gauss-swells.csd: A Swell with a Random Curve
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.3.3_b_transeg

          instr     1

itype     gauss     10             ; genera valori casuali positivi e negativi (range = 10)

kenv      transeg   0, p3/2, itype, .6, p3/2, itype, 0

a1        vco2      kenv, 220, 10  ; square wave

          outall    a1

          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1 1 1 1 1 1

i 1 0 2
</CsScore>
</CsoundSynthesizer>
