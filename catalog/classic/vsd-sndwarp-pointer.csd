<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; vsd-sndwarp-pointer.csd: Virtual Sound: Point at a Place in the Sound
; Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Classic style.
; From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; sndwrp3.orc
          instr     1
iwindfun  =         1          ; envelope window
isampfun  =         2          ; table with sampled sound
ibeg      =         0
iwindsize =         2000
iwindrand =         400
ioverlap  =         10
aresamp   line      1, p3, p5  ; the last resampling factor
kenv      line      1, p3, .1
itimemode =         1
atime     line      0, p3, p4  ; the end of the reading, in seconds
asig1, asig2, acmp1, acmp2 sndwarpst 1, atime, aresamp, isampfun, ibeg, iwindsize, iwindrand, ioverlap, iwindfun, itimemode
abal1     balance   asig1, acmp1
abal2     balance   asig2, acmp2
          outs      abal1*1.01, abal2*1.01
          endin
</CsInstruments>
<CsScore>
; the score of the book reads 10 seconds of sound in 2. More speeds are added here
f 1 0 16384 9 .5 1 0
f 2 0 262144 1 "virtualsound_voice.wav" 0 0 0
i 1 0    2 3 2
i 1 2.5  6 3 1
i 1 9    6 3 .5
i 1 15.5 6 1 1.5
e
</CsScore>
</CsoundSynthesizer>
