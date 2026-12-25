<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rcb-speech-blurred.csd: Blur the Voice
; Unknown author. From The Csound Catalog: Processing Studies. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

ifftsize  =         1024

iwtype    =         1         ; cleaner with hanning window
kblur     line      0, p3, 1  ; blurtime
imdel     =         p4        ; max blurtime

; asig  in
; asig,asig2 diskin "1bow7.aif",1
asig, asig2 diskin    "hamlet-stereo.aif", 1
; asig,asig2 diskin "rodLong.aif",1
fsig      pvsanal   asig, ifftsize, ifftsize/4, ifftsize, iwtype
ftps      pvsblur   fsig, kblur, imdel
atps      pvsynth   ftps

          outs      atps*3.1, atps*3.1
          endin
</CsInstruments>
<CsScore>
i 1 0  6 .1
i 1 7  6 .3
i 1 14 6 .5
i 1 21 6 .8
</CsScore>
</CsoundSynthesizer>
