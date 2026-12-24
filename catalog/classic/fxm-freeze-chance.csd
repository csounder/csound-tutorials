<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-freeze-chance.csd: Freezing by Chance
; Joachim Heintz. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         16
nchnls    =         2
0dbfs     =         1

; ; example written by joachim heintz 2009

          seed      0

          instr     1
ifftsize  =         1024
ioverlap  =         ifftsize / 4
iwinsize  =         ifftsize
iwinshape =         1                                           ; von-Hann window
Sfile1    =         "fox.wav"
ain       soundin   Sfile1
kfreq     randomh   .7, 1.1, 3                                  ; probability of freezing freqs: 1/4
kamp      randomh   .7, 1.1, 3                                  ; idem for amplitudes
fftin     pvsanal   ain, ifftsize, ioverlap, iwinsize, iwinshape ; fft-analysis of file
freeze    pvsfreeze fftin, kamp, kfreq                          ; freeze amps or freqs independently
aout      pvsynth   freeze                                      ; resynthesize
          outall    aout*.85
          endin
</CsInstruments>
<CsScore>
i 1 0 2.757
e
</CsScore>
</CsoundSynthesizer>
