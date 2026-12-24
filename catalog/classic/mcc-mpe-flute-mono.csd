<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-mpe-flute-mono.csd: A Flute That Glides
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giWfn     ftgen     0, 0, 131072, 20, 2
giDelayedConcaveCurve ftgen     0, 0, 4097, 16, 0, 2000, 0, 0, 4096-2000, -2, 1
giConcaveCurve ftgen     0, 0, 4097, 16, 0, 4096, 1, 1
gisine    ftgen     0, 0, 4096, 10, 1
          instr     1999  ; the end
          event_i   "e", 0, 17
          endin

          instr     1
iNote     =         p4
gkNote    =         iNote
giVel     ampmidi   1
ichn      =         1
kporttime linseg    0, 0.0001, 0.02

gkpres    aftouch   0, 1

gkbend    pchbend   0, 48

ky        init      0.5   ; controller 74, 0 to 1
gky       tablei    ky, giDelayedConcaveCurve, 1

; only start a new note if this is the first note played (monophonic)
          if active:i(p1)==1 then
          turnon    p1+1
          endif
          endin

          instr     2
; if all notes have been released, turn off this note
          if active:k(p1-1)==0 then
          turnoff
          endif

kPortTime linseg    0, 0.001, 0.02
kNote     portk     gkNote, kPortTime * 0.06

iVel      =         giVel

kbend     portk     gkbend, kPortTime

kpres     portk     gkpres, kPortTime*2

ky        portk     gky, kPortTime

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

kjet      =         0.4 - ky*0.3
kpres     tablei    kpres, giConcaveCurve, 1
kngain    =         (1-(kpres*1))

kngainE   expon     1-(iVel*0.5), 0.1, 0.01
kngain    ntrpol    kngainE, kngain, linseg:k(0, 0.07, 1)

kvibf     =         0
kviba     =         0
aSig      wgflute   kAmp*0.4, cpsmidinn(kNote + kbend), kjet, 0, 0, kngain, kvibf, kviba, gisine, 20

aSig      buthp     aSig, cpsmidinn(kNote + kbend)
aSig      tone      aSig, 7000

aSig      tone      aSig, kCF

; release envelope
aEnv      linsegr   1, 0.05, 0
aSig      *=        aEnv * 2

          outs      aSig*30, aSig*30

          chnmix    aSig * 0.1, "SendL"
          chnmix    aSig * 0.1, "SendR"
          endin

          instr     Reverb
aL        chnget    "SendL"
aR        chnget    "SendR"
          chnclear  "SendL"
          chnclear  "SendR"
aL, aR    reverbsc  aL, aR, 0.72, 4000
          outs      aL*30, aR*30
          endin
</CsInstruments>
<CsScore>
i 1999     0 17  ; stops after 17 seconds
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
