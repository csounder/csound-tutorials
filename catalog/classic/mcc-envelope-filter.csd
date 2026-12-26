<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-envelope-filter.csd: The Playing Opens the Filter
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Author: Iain McCurdy (2012)

          opcode    EnvelopeFollower, a, akkkkkkk
ain, ksens, katt, krel, kfreq, ktype, kres, kdist xin ; READ IN INPUT ARGUMENTS
          setksmps  4
; ATTCK.REL.  -  ADJUST THE RESPONSE OF THE ENVELOPE FOLLOWER HERE
aFollow   follow2   ain, katt, krel                ; AMPLITUDE FOLLOWING AUDIO SIGNAL
kFollow   downsamp  aFollow                        ; DOWNSAMPLE TO K-RATE
kFollow   expcurve  kFollow/0dbfs, 0.5             ; ADJUSTMENT OF THE RESPONSE OF DYNAMICS TO FILTER FREQUENCY MODULATION
kFrq      =         kfreq + (kFollow*ksens*10000)  ; CREATE A LEFT CHANNEL MODULATING FREQUENCY BASE ON THE STATIC VALUE CREATED BY kfreq AND THE AMOUNT OF DYNAMIC ENVELOPE FOLLOWING GOVERNED BY ksens
kFrq      limit     kFrq, 20, sr/2                 ; LIMIT FREQUENCY RANGE TO PREVENT OUT OF RANGE FREQUENCIES
          if ktype==1 then
aout      lpf18     ain, kFrq, kres, kdist         ; REDEFINE AUDIO SIGNAL AS FILTERED VERSION OF ITSELF
          elseif ktype==2 then
aout      moogladder ain, kFrq, kres               ; REDEFINE AUDIO SIGNAL AS FILTERED VERSION OF ITSELF
          elseif ktype==3 then
aFrq      interp    kFrq
aout      butlp     ain, aFrq                      ; REDEFINE AUDIO SIGNAL AS FILTERED VERSION OF ITSELF
          elseif ktype==4 then
aout      tone      ain, kFrq                      ; REDEFINE AUDIO SIGNAL AS FILTERED VERSION OF ITSELF
          endif
          xout      aout                           ; SEND AUDIO BACK TO CALLER INSTRUMENT
          endop

          opcode    SwitchPort, k, kii
kin, iupport, idnport xin
kold      init      0
kporttime =         (kin<kold?idnport : iupport)
kout      portk     kin, kporttime
kold      =         kout
          xout      kout
          endop

          instr     1
ksens     init      0.65                           ; Sensitivity, 0 to 1
katt      init      0.01                           ; Attack, 0.001 to 0.5
krel      init      0.2                            ; Release, 0.001 to 0.5
kfreq     init      1000                           ; Frequency, 10 to 10000
ktype     init      1                              ; Type, 1 to 4: lpf18 | moogladder | butlp | tone

kres      init      0.75                           ; Resonance, 0 to 1
kdist     init      0                              ; Distortion, 0 to 1
klevel    init      1                              ; Level, 0 to 1
a1        diskin2   "fox.wav", 1, 0, 1             ; the live input
a2        =         a1
; a1,a2 diskin2 "808loop.wav",1,0,1
; a1 = a1*0.4
; a2 = a2*0.4

amix      sum       a1, a2
krms      rms       amix*0.5
krms      pow       krms, 0.75
krms      SwitchPort krms, 0.01, 0.2
kon       =         1
koff      =         0

kOnTrig   trigger   krms, 1/6^1.5, 0
kOffTrig  trigger   krms, 1/6^1.5, 1
          if kOnTrig==1 then
          chnset    kon, "lev1"
          elseif kOffTrig==1 then
          chnset    koff, "lev1"
          endif
kOnTrig   trigger   krms, 2/6^1.5, 0
kOffTrig  trigger   krms, 2/6^1.5, 1
          if kOnTrig==1 then
          chnset    kon, "lev2"
          elseif kOffTrig==1 then
          chnset    koff, "lev2"
          endif
kOnTrig   trigger   krms, 3/6^1.5, 0
kOffTrig  trigger   krms, 3/6^1.5, 1
          if kOnTrig==1 then
          chnset    kon, "lev3"
          elseif kOffTrig==1 then
          chnset    koff, "lev3"
          endif
kOnTrig   trigger   krms, 4/6^1.5, 0
kOffTrig  trigger   krms, 4/6^1.5, 1
          if kOnTrig==1 then
          chnset    kon, "lev4"
          elseif kOffTrig==1 then
          chnset    koff, "lev4"
          endif
kOnTrig   trigger   krms, 5/6^1.5, 0
kOffTrig  trigger   krms, 5/6^1.5, 1
          if kOnTrig==1 then
          chnset    kon, "lev5"
          elseif kOffTrig==1 then
          chnset    koff, "lev5"
          endif

a1        EnvelopeFollower a1, ksens, katt, krel, kfreq, ktype, kres*0.95, kdist*100
a2        EnvelopeFollower a2, ksens, katt, krel, kfreq, ktype, kres*0.95, kdist*100
a1        =         a1 * klevel * (1 - ((kdist*0.3)^0.02)) ; scale amplitude according to distortion level (to compensate for gain increases it applies)
a2        =         a2 * klevel * (1 - ((kdist*0.3)^0.02))
          outs      a1*2.7, a2*2.7
          endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
