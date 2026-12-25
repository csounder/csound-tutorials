<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; vsd-sndwarp-stretch.csd: Virtual Sound: Bend Time and Pitch
; Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Classic style.
; From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; sndwrp1.orc
          instr     1
iwindfun  =         1  ; envelope window
isampfun  =         2  ; table with sampled sound
ibeg      =         0
iwindsize =         2000
iwindrand =         400
ioverlap  =         10
itimemode =         0
awarp     line      1, p3, .1
aresamp   line      1, p3, 2
kenv      line      1, p3, .1

asig      sndwarp   kenv, awarp, aresamp, isampfun, ibeg, iwindsize, iwindrand, ioverlap, iwindfun, itimemode
          outall    asig*.305
          endin
</CsInstruments>
<CsScore>
; sndwrp1.sco
f 1 0 16384 9 .5 1 0  ; half sine wave period
f 2 0 131072 1 "virtualsound_voice.wav" 0 0 0
i 1 0   2
i 1 2.5 6
i 1 9   12
</CsScore>
</CsoundSynthesizer>
