<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-string-harmonics.csd: Harmonics on a Piano String
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giImp     ftgen     0, 0, 4097, 9, 0.5, 1, 0  ; shape for the hammer inpulse
gidetuning ftgen     0, 0, 128, 21, 1, 1      ; random array used for fixing unique detune values for each note
giDryMap  ftgen     0, 0, 4096, 7, 1, 2048, 1, 2048, 0 ; dry mixer control mapping
giWetMap  ftgen     0, 0, 4096, 7, 0, 2048, 1, 2048, 1 ; wet mixer control mapping
gaSendM, gaSendL, gaSendR init      0         ; initialise variable used for sending audio between instruments

          opcode    Oscil1a, a, iii           ; an oscillator that plays a single cycle of an audio waveform at a-rate
iamp, ifrq, ifn xin
aptr      line      0, 1/ifrq, 1
asig      tablei    aptr, ifn, 1
aenv      linseg    1, 1/ifrq, 1, 0.001, 0
          xout      asig*iamp*aenv
          endop

          instr     1                         ; read in widgets
gkdetune  init      1.5                       ; Strings: Detune, 0 to 50
gkrelease init      0.15                      ; Strings: Release, 0.01 to 12
gkHarmRange init      0.645                   ; Harmonic: Velocity, 0 to 2
gkHarmOffset init      0                      ; Harmonic: Offset, -1 to 1
gkHarmKybd init      0                        ; Harmonic: Keyboard track, 0 to 1
gkNumRange init      15                       ; Fundamental: Range, 0 to 127
gkNumOffset init      30                      ; Fundamental: Offset, 0 to 127
gkHammFrq init      100                       ; Attack hammer: Offset, 1 to 4000
gkHammTrk init      0.33                      ; Attack hammer: Keyboard track, 0 to 1
gkRelHammAmp init      0.3                    ; Release hammer: Amplitude, 0 to 1
gkRelHammFrq init      100                    ; Release hammer: Offset, 1 to 4000
gkRelHammTrk init      0.4                    ; Release hammer: Keyboard track, 0 to 1
gkAmpVel  init      0.5                       ; Amplitude: Velocity, 0 to 1
gkAmp     init      0.3                       ; Amplitude: Amplitude, 0 to 1
gkToneVel init      0.75                      ; Attack hammer: Velocity, 0 to 1
gkDryWet  init      0.3                       ; Reverb: Dry/wet, 0 to 1
gkDry     table     gkDryWet, giDryMap, 1     ; map dry/wet control
gkWet     table     gkDryWet, giWetMap, 1     ;
gkRvbSize init      0.55                      ; Reverb: Size, 0.4 to 0.999
gkRvbLPF  init      3000                      ; Reverb: Damping, 50 to 20000
gkStWidth init      0.01                      ; Stereo: Width, 0.0001 to 0.1

gkStMix   init      0.5                       ; Stereo: Dry/wet, 0 to 1
gkfeedback init      1                        ; Strings: Sustain, 0 to 1
gkcutoff  init      1                         ; Strings: Damping, 0.001 to 1
gkDoubleStrength init      0                  ; Harmonic: Double strength
          endin

          instr     2                         ; hammered string instrument
; Fundemental
inum      =         p4
iNumOffset =         i(gkNumOffset)
iNumRange =         i(gkNumRange)
icps      =         cpsmidinn(((inum/127) * iNumRange) + iNumOffset) ; derive fundemental frequency
acps      interp    icps

; Impulse
; ;(click impulse)
; aImpls mpulse 1,0

; ;(noise impulse)
; aNoise pinkish 1
; iatt = 0.001
; isus = 0.05
; idec = 0.01
; isuslev veloc 0.5,1
; aEnv linseg 0,iatt,isuslev,isus,isuslev,idec,0
; aImpls = aNoise * aEnv
; aImpls butlp aImpls,1000

; (hammer impulse)
krel      release
krel      init      0
krms      init      0
ktrig     trigger   krel, 0.5, 0
          if ktrig==1 then
          reinit    RELEASE_HAMMER
          endif

RELEASE_HAMMER:
          if i(krel)==1 then                  ; Insert release hammer values
iAmpVel   =         i(gkRelHammAmp) * (( i(krms) * 3) + 0.03)
ifrq      =         i(gkRelHammFrq) * semitone(i(gkRelHammTrk)*inum)
          else
ifrq      =         i(gkHammFrq) * semitone(i(gkHammTrk)*inum)
iAmpVel   =         1-i(gkAmpVel)+p5*(1-(1-i(gkAmpVel)))/127
          endif

aImpls    Oscil1a   iAmpVel, ifrq, giImp

          rireturn
icf       =         12-(8*i(gkToneVel))+p5*(12-(12-(8*i(gkToneVel))))/127
aImpls    butlp     aImpls, cpsoct(icf)

; Harmonic
iHarmVel  =         i(gkHarmRange)+p5*(0-(i(gkHarmRange)))/127
iHarmKybd =         (i(gkHarmKybd) * (128-inum))/128
iHarmRatio =         1 + i(gkHarmOffset) + iHarmVel + iHarmKybd

; Detuning
idetune   table     inum, gidetuning          ; = i(gkdetune)
idetune   =         idetune * i(gkdetune)

; Double Waveguide Filter
kcutoff   =         (sr/2)*gkcutoff
kfeedback =         0.249999999*gkfeedback
aWg2      wguide2   aImpls, acps*cent(idetune), acps*iHarmRatio*cent(idetune), kcutoff, kcutoff, kfeedback, kfeedback
aWg2_2    wguide2   aImpls, acps*cent(-idetune), acps*iHarmRatio*cent(-idetune), kcutoff, kcutoff, kfeedback, kfeedback
          if gkDoubleStrength==1 then
aWg2      wguide2   aWg2*  0.13, acps*cent(idetune), acps*iHarmRatio*cent(idetune), kcutoff, kcutoff, kfeedback, kfeedback
aWg2_2    wguide2   aWg2_2*0.13, acps*cent(-idetune), acps*iHarmRatio*cent(-idetune), kcutoff, kcutoff, kfeedback, kfeedback
          endif
aWg2      dcblock2  aWg2+aWg2_2

krms      rms       aWg2

; Release
irel      =         i(gkrelease)
kCF       expsegr   sr/3, irel, 20
aEnv      expsegr   1, irel, 0.001
aWg2      tone      aWg2, kCF
aWg2      =         aWg2 * aEnv

gaSendM   =         gaSendM + aWg2
          endin

          instr     98                        ; spatialising short delays
ktrig     changed   gkStWidth
          if ktrig==1 then
          reinit    UPDATE
          endif
UPDATE:
iDelTimL  random    0.00001, i(gkStWidth)
aDelSigL  delay     gaSendM, iDelTimL
iDelTimR  random    0.00001, i(gkStWidth)
aDelSigR  delay     gaSendM, iDelTimR
          rireturn
kDry      table     gkStMix, giDryMap, 1
kWet      table     gkStMix, giWetMap, 1
aL        =         ((gaSendM*kDry)+(aDelSigL*kWet)) * gkDry
aR        =         ((gaSendM*kDry)+(aDelSigR*kWet)) * gkDry
gaSendL   =         gaSendL + gaSendM + aDelSigL
gaSendR   =         gaSendR + gaSendM + aDelSigR
          outs      aL*gkAmp, aR*gkAmp
          clear     gaSendM
          endin

          instr     99
aL, aR    reverbsc  gaSendL, gaSendR, gkRvbSize, gkRvbLPF
          outs      aL*gkWet*gkAmp, aR*gkWet*gkAmp
          clear     gaSendL, gaSendR
          endin
</CsInstruments>
<CsScore>
i 1  0 40
i 98 0 40
i 99 0 40

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.57 48 100
i 2 0.6 0.57 55 80
i 2 1.2 0.57 60 90
i 2 1.8 0.57 63 85
i 2 2.4 0.57 67 95
i 2 3   0.57 72 110
i 2 3.6 0.57 70 90
i 2 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
