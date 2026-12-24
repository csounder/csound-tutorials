<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-mpe-flute.csd: A Flute for the Seaboard
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giWfn     ftgen     0, 0, 131072, 20, 2
giS_Map   ftgen     0, 0, 4096, 19, 0.5, 0.5, 270, 0.5
giDelayedConcaveCurve ftgen     0, 0, 4096, 16, 0, 2000, 0, 0, 4096-2000, -2, 1
gisine    ftgen     0, 0, 4096, 10, 1

          instr     1
iNote     =         p4
iVel      =         1*p5/127
ichn      =         1
kpres     init      0
kbend     init      0
ky        =         0.5  ; controller 74, 0 to 1

kporttime linseg    0, 0.0001, 0.02

kbend     portk     kbend, kporttime
kpres     portk     kpres, kporttime*2
ky        portk     ky, kporttime

; cross from velocity to pressure
kCross    linseg    0, 0.3, 0, 0.4, 1
iAmpVel   =         ampdbfs((1-iVel) * -9)
kPresAmp  =         ampdbfs((1-kpres) * -9)
kAmp      ntrpol    iAmpVel, kPresAmp, kCross

; filter
iCFVel    =         cpsoct((iVel*9) + 4)
kCFVel    expon     iCFVel, 1, 100
kCFPres   =         cpsoct((kpres*9) + 4)
kCF       ntrpol    kCFVel, kCFPres, kCross

kjet      =         0.4 - ky * 0.3
kJetJit   jspline   0.01, 1, 4
kjet      +=        kJetJit
kngain    =         (1-(kpres*0.88))
kngain    *=        1 + jspline:k(0.1, 2, 5)
kvibf     =         0
kviba     =         0
kNoteJit  jspline   0.1, 2, 5
aSig      wgflute   kAmp * 0.37, cpsmidinn(iNote + kbend + kNoteJit), kjet, 0, 0, kngain, kvibf, kviba, gisine, 20

aSig      buthp     aSig, cpsmidinn(iNote + kbend)
aSig      tone      aSig, 7000

aSig      tone      aSig, kCF

; release envelope
aEnv      linsegr   1, 0.05, 0
aSig      *=        aEnv

          outs      aSig*6.2, aSig*6.2

          chnmix    aSig * 0.1, "SendL"
          chnmix    aSig * 0.1, "SendR"

          endin

          instr     Reverb
aL        chnget    "SendL"
aR        chnget    "SendR"
          chnclear  "SendL"
          chnclear  "SendR"
aL, aR    reverbsc  aL, aR, 0.72, 4000
          outs      aL*6.2, aR*6.2
          endin
</CsInstruments>
<CsScore>
i "Reverb" 0 14

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
