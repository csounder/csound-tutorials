<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mta-random-sines.csd: Clouds of Random Sines
; Richard Boulanger. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE KNOBS
gkTrigger init      1      ; Trigger
gkReTrigger init      0    ; Re trigger
gkRate    init      0.15   ; Re trig rate, 0.1 to 0.3
gkMaxDur  init      0.05   ; Maximum duration, 0.001 to 1
gkNumInstrs init      100  ; Number of voices, 10 to 200
gk1frqLow init      333    ; 1Freq low, 40 to 4000
gk1frqHi  init      1000   ; 1Freq high, 40 to 4000
gk1durLow init      1      ; 1Dur low, 0.8 to 2
gk1durHi  init      6      ; 1Dur high, 1 to 8
gk2frqLow init      1000   ; 2Freq low, 650 to 2750
gk2frqHi  init      3760   ; 2Freq high, 800 to 4000
gk2durLow init      0.4    ; 2Dur low, 0.3 to 4
gk2durHi  init      2      ; 2Dur high, 0.9 to 6
gk3frqLow init      50     ; 3Freq low, 40 to 400
gk3frqHi  init      200    ; 3Freq high, 80 to 600
gk3durLow init      0.4    ; 3Dur low, 0.3 to 0.9
gk3durHi  init      1      ; 3Dur high, 0.4 to 2
gkVolume  init      0.75   ; Volume, 0 to 1
gkTranspose init      1    ; Transpose, 0.1 to 6
gkPan     init      0.5    ; FX pan, 0 to 1
gkChorus  init      0.6    ; Chorus, 0 to 1
gkReverb  init      0.7    ; Reverb, 0 to 1
; Initialize the global variables.

          seed      0

gaChorL   init      0
gaChorR   init      0

gaRevL    init      0
gaRevR    init      0

gisine    ftgen     0, 0, 2^10, 10, 1

          instr     1

kTrig     =         gkTrigger
kReTrig   =         gkReTrigger

          if kReTrig == 1 then
kTrig     metro     gkRate
          endif

          if changed(kTrig) == 1 then
          event     "i", "Generate", 0, i(gkMaxDur)
          endif

          endin

          instr     Generate

iNumInstrs =         i(gkNumInstrs)

indx      =         0

gi1frqLow =         i(gk1frqLow)+rnd(10)
gi1frqHi  =         i(gk1frqHi)+rnd(40)
gi1durLow =         i(gk1durLow)+rnd(.12)
gi1durHi  =         i(gk1durHi)+rnd(.16)

gi2frqLow =         i(gk2frqLow)+rnd(4)
gi2frqHi  =         i(gk2frqHi)+rnd(44)
gi2durLow =         i(gk2durLow)+rnd(.12)
gi2durHi  =         i(gk2durHi)+rnd(.18)
gi2strtHi =         i(gkMaxDur)-gi2durHi

gi3frqLow =         i(gk3frqLow)+rnd(10)
gi3frqHi  =         i(gk3frqHi)+rnd(40)
gi3durLow =         i(gk3durLow)+rnd(.12)
gi3durHi  =         i(gk3durHi)+rnd(.16)
gi3strtHi =         i(gkMaxDur)-gi3durHi

gi4frqLow =         i(gk3frqLow)+rnd(4)
gi4frqHi  =         i(gk3frqHi)+rnd(44)
gi4durLow =         i(gk3durLow)+rnd(.12)
gi4durHi  =         i(gk3durHi)+rnd(.18)
gi4strtHi =         i(gkMaxDur)-gi3durHi

loop:

iamp      =         1/iNumInstrs

istrt1    =         0
idur1     random    gi1durLow, gi1durHi
ifreq1    random    gi1frqLow, gi1frqHi
ipan1     random    0, 1

istrt2    random    2, gi2strtHi
idur2     random    gi2durLow, gi2durHi
ifreq2    random    gi2frqLow, gi2frqHi
ipan2     random    0, 1

istrt3    random    3, gi3strtHi
idur3     random    gi3durLow, gi3durHi
ifreq3    random    gi3frqLow, gi3frqHi
ipan3     random    0, 1

istrt4    random    5, gi3strtHi
idur4     random    gi3durLow, gi3durHi
ifreq4    random    gi3frqLow, gi3frqHi
ipan4     random    0, 1

          event_i   "i", "PlaySines", istrt1, idur1, iamp, ifreq1, ipan1
          event_i   "i", "PlaySines", istrt2, idur2, iamp, ifreq2, ipan2
          event_i   "i", "PlaySines", istrt3, idur3, iamp, ifreq3, ipan3
          event_i   "i", "PlaySines", istrt4, idur4, iamp, ifreq4, ipan4

          loop_lt   indx, 1, iNumInstrs, loop

          endin

          instr     PlaySines

gkVol     =         gkVolume

iRevL     =         .54+rnd(.3)
iRevR     =         .38+rnd(.28)
iChorL    =         .6+rnd(.3)
iChorR    =         .56+rnd(.33)
ishape1   =         int(rnd(12))
ishape2   =         -1*(int(rnd(12)))
ipeak     random    0, 1

asigL     poscil3   p4, p5*i(gkTranspose), gisine
asigR     poscil3   p4, p5*i(gkTranspose), gisine
aenv      transeg   0, p3*ipeak, ishape1, 1, p3-p3*ipeak, ishape2, 0
aDry      =         (asigL + asigR)*aenv
aDryL, aDryR pan2      aDry, p6 ; *chnget:k("pan")
aWetL, aWetR pan2      aDry, gkPan
          outs      (aDryL*gkVol)*4.7, (aDryR*gkVol)*4.7

          vincr     gaRevL, aWetL*iRevL
          vincr     gaRevR, aWetR*iRevR
          vincr     gaChorL, aWetL*iChorL
          vincr     gaChorR, aWetR*iChorR
          endin

          instr     Chorus ; from Lazzarini

gkChor    =         gkChorus
          denorm    gaChorL, gaChorR
amod1     =         randi:a(3, .75)+oscili(2, .35)+31
amod2     =         randi:a(2, .65)+oscili(3, .55)+29
aL        =         vdelay(gaChorL, amod1, 35)
aR        =         vdelay(gaChorR, amod2, 35)
          outs      (aL*gkVolume*gkChorus)*4.7, (aR*gkVolume*gkChorus)*4.7
          clear     gaChorL, gaChorR
          endin

          instr     Reverb
gkChor    =         gkReverb
          denorm    gaRevL, gaRevR
aL, aR    reverbsc  gaRevL, gaRevR, 0.85, 12000, sr, 0.5, 1
          outs      (aL*gkVolume*gkReverb)*4.7, (aR*gkVolume*gkReverb)*4.7
          clear     gaRevL, gaRevR
          endin
</CsInstruments>
<CsScore>
i 1        0 14
i "Chorus" 0 14
i "Reverb" 0 14
e
</CsScore>
</CsoundSynthesizer>
