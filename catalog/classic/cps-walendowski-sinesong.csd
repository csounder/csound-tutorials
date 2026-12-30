<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-walendowski-sinesong.csd: Generative Sine Song
; Szymon Walendowski. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ksmps = 64

; reverb buffers
gaRvbSendL init      0
gaRvbSendR init      0
; minor pentatonic arays
giArr1[]  fillarray 110.00, 130.81, 146.83, 164.81, 196.00
giArr2[]  fillarray 220.00, 261.63, 293.66, 329.63, 392.00
giArr3[]  fillarray 440.00, 523.25, 587.33, 659.25, 784.00

          instr     1  ; notes
kVolume   chnget    "globalVolume"
kenv      linen     0.2, p3/2, p3, p3/2
asig      oscili    kenv, p4
          outs      (asig * p5 * kVolume)*2.3, (asig *(1 - p5)*kVolume)*2.3
gaRvbSendL =         gaRvbSendL + (asig * 0.9)
gaRvbSendR =         gaRvbSendR + (asig * 0.9)
          endin

          instr     2  ; scheduler
irampdur1 =         1 + rnd(4)
irampdur2 =         1 + rnd(4)
irampdur3 =         1 + rnd(4)
irandpitch1 =         floor(rnd(4.9))
irandpitch2 =         floor(rnd(4.9))
irandpitch3 =         floor(rnd(4.9))

          schedule(1, 0, irampdur1, giArr1[irandpitch1],0.5)
          schedule(1, 0, irampdur2, giArr2[irandpitch2],rnd(1))
          schedule(1, 0, irampdur3, giArr3[irandpitch3],rnd(1))
          schedule(2, irampdur1+rnd(7), 0.1)
          endin

          instr     3  ; reverb
kroomsize init      0.99
kHFDamp   init      0.9
aRvbL, aRvbR freeverb  gaRvbSendL, gaRvbSendR, kroomsize, kHFDamp
          outs      aRvbL*2.3, aRvbR*2.3
          clear     gaRvbSendL
          clear     gaRvbSendR
          endin
</CsInstruments>
<CsScore>
i 2 0 120
i 3 0 120
</CsScore>
</CsoundSynthesizer>
