<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-pvsceps.csd: Cepstrum
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

a1        diskin    "fox.wav", 1, 0, 1
k1        randh     80, 2.5
a2        vco2      8, 220+k1
fsig      pvsanal   a1, 1024, 256, 1024, 1
fsig2     pvsanal   a2, 1024, 256, 1024, 1
keps[]    pvsceps   fsig, p4
kenv[]    cepsinv   keps
fenv      tab2pvs   r2c(kenv)
fvoc      pvsfilter fsig2, fenv, 1
asig      pvsynth   fvoc
          outs      asig*.81, asig*.81
          endin
</CsInstruments>
<CsScore>
i 1 0 30 30  ; p4 -= the number of retained coefficients
e
</CsScore>
</CsoundSynthesizer>
