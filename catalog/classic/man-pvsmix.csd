<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-pvsmix.csd: Mix Two Spectra
; Menno Knevel. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; by Menno Knevel 2021

          instr     1

asig1     diskin2   "beats.wav", .5, 0, 1      ; signal in 1 at half speed
asig2     diskin2   "beats.wav", 1, 0, 1       ; signal in 2
fsig1     pvsanal   asig1, 1024, 256, 1024, 0  ; pvoc analysis
fsig2     pvsanal   asig2, 1024, 256, 1024, 0  ; of both signals
fsall     pvsmix    fsig1, fsig2
asig      pvsynth   fsall
          outs      asig*.73, asig*.73

          endin
</CsInstruments>
<CsScore>
i 1 0 8
e
</CsScore>
</CsoundSynthesizer>
