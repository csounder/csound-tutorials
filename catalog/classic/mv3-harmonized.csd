<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-harmonized.csd: Four Violas from One
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.11.5_harmonizer

          instr     1

asample   diskin2   "BratscheMono.wav", 1, 0, 1
iwintype  =         1                                   ; 0 = Hanning window
fftin     pvsanal   asample, 4096, 256, 4096, iwintype  ; fft-analysis of file

; harmonizer
fsig1     pvscale   fftin, .5
fsig2     pvscale   fftin, 1.2
fsig3     pvscale   fftin, 1.6
fsig4     pvscale   fftin, 3

aout1     pvsynth   fsig1                               ; risintesi
aout2     pvsynth   fsig2
aout3     pvsynth   fsig3
aout4     pvsynth   fsig4

aharmon   sum       aout1, aout2, aout3, aout4

          outall    aharmon*.59
          endin
</CsInstruments>
<CsScore>
i 1 0 20
</CsScore>
</CsoundSynthesizer>
