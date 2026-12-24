<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-smooth-spectrum.csd: A Blurred Voice
; Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
kacf      =         p4
kfcf      =         p5
asig      diskin2   "fox.wav", 1, 0, 1        ; the live input
fsig      pvsanal   asig, 1024, 256, 1024, 1  ; analyse it
ftps      pvsmooth  fsig, kacf, kfcf
atps      pvsynth   ftps                      ; synthesise it
          outs      (atps*3)*.43, (atps*3)*.43
          endin
</CsInstruments>
<CsScore>
;         amp  freq
i 1 0  10 0.01 0.01  ; smooth amplitude and frequency with cutoff frequency of filter at 1% of 1/2 frame-rate (ca 0.86 Hz)
i 1 10 10 1    0.01  ; no smoothing on amplitude, but frequency with cf at 1% of 1/2 frame-rate (ca 0.86 Hz)
i 1 20 10 0.01 1  ; smooth amplitude with cf at 0.1% of 1/2 frame-rate (ca 0.086 Hz)
; and no smoothing of frequency
</CsScore>
</CsoundSynthesizer>
