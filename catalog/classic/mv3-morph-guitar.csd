<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-morph-guitar.csd: From Viola to Guitar and Back
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.11.3_morphing

          instr     1

asnd1     diskin2   "BratscheMono.wav", 1, 0, 1
asnd2     diskin2   "guitar.wav", 1, 0, 1

fftin1    pvsanal   asnd1, 1024, 256, 1024, 1    ; fft-analysis of file
fftin2    pvsanal   asnd2, 1024, 256, 1024, 1    ; fft-analysis of file

kfreq     linseg    0, p3/2, 1, p3/2, 0
kamp      linseg    0, p3/2, 1, p3/2, 0

fmorph    pvsmorph  fftin1, fftin2, kamp, kfreq  ; interpolazione tra le due sorgenti

aout      pvsynth   fmorph                       ; risintesi

          outall    aout
          endin
</CsInstruments>
<CsScore>
i 1 0 20
</CsScore>
</CsoundSynthesizer>
