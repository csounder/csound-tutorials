<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-first-reverb.csd: A First Effect
; Unknown author. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sr is set by the host

          instr     1
kFDBack   init      0.2                 ; Size, 0 to 1
kFco      init      10000               ; Cutoff, 0 to 22000
kGain     init      0.5                 ; Gain, 0 to 1
aInL      diskin2   "fox.wav", 1, 0, 1  ; the live input
aInR      diskin2   "fox.wav", 1, 0, 1  ; the live input
aOutL, aOutR reverbsc  aInL, aInR, kFDBack, kFco
          outs      (aOutL*kGain)*12, (aOutR*kGain)*12
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1
i 1 0 36
</CsScore>
</CsoundSynthesizer>
