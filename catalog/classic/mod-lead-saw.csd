<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-lead-saw.csd: A Lead with Glide and Vibrato
; Sam Marston. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gaOutL    init      0
gaOutR    init      0

          alwayson  3

; instrument will be triggered by keyboard widget
          instr     1999                               ; the end
          event_i   "e", 0, 8
          endin

          instr     1

gkFreqCC  init      101.6                              ; controller 7, 0 to 127
gkMdwhl   init      0                                  ; controller 1, 0 to 127
icps      =         cpsmidinn(p4)
iamp      =         p5/127
giamp     =         iamp
gkcps     =         icps                               ; set global variable for oscillator frequency to MIDI freq.
; coexisting notes are piled up so that the lasat note played will dictate the value of gkcps
; gkpb    init 0
; midipitchbend gkpb, 0.5, 2
gkpb      pchbend   1, 2
; gkpbs    scale2 gkpb, mtof(-2), mtof(2), -1, 1, 0.001

; kcps  =  kcps+kpb

; only turn instr 2 on for the first note of a legato phrase
          if active:i(p1) == 1 then
          turnon    2
          endif

          endin

          instr     2

irvbgain  =         0.2

; kGS     gainslider gkMdwhl
kMdwhl    scale2    gkMdwhl, 0, 1, 0, 127, 0.01
kVibdpth  scale2    kMdwhl, 0, 0.05, 0, 1, 0.01

kRate     =         10
kRtRnge   scale     kMdwhl, kRate, 0
kVib      poscil    kVibdpth, kRtRnge

; OSCILLATOR

ifn       =         2

kporttime =         0.02
kport     =         kporttime * linseg:k(0, 0.001, 1)  ; change 0.05 for longer or shorter portamento times
kcps      portk     gkcps, kport

isus      =         1
aEnv      linsegr   0, 0.1, giamp, 4, giamp*isus, 0.1, 0
a1        poscil    aEnv, (kcps+(kcps*gkpb))*(1+kVib), ifn
a1        *=        linsegr:a(0, 0.01, 1, 0.01, 0)

; FILTER

icf       =         15000*giamp
iatt      =         0.1
idec      =         4
islev     =         icf*1
irel      =         0.1
kres      =         0.1
kcf       linsegr   0.01, iatt, icf, idec, islev, irel, 0.001

aFilt1    moogladder a1, kcf, kres

kgainslider gainslider gkFreqCC
kscaled   scale2    kgainslider, 150, 20000, 0, 1, 0.01

aFilt2    moogvcf2  aFilt1, kscaled, 0.1

kVscaled  scale2    kgainslider, 0.5, 2, 0, 1, 0.01

          outs      (0.5*(aFilt2*kVscaled))*3.9, (0.5*(aFilt2*kVscaled))*3.9

gaOutL    =         gaOutL + (aFilt2*irvbgain)
gaOutR    =         gaOutR + (aFilt2*irvbgain)

; when all MIDI notes (instr 1) have been released, turn this instrument off
          if active:k(1) == 0 then
          turnoff
          endif

          endin

          instr     3

; REVERB

irvbtime  =         0.7

aL, aR    reverbsc  gaOutL, gaOutR, irvbtime, 5000

; aCL compress2 aL,

          outs      aL*3.9, aR*3.9

gaOutL    =         0
gaOutR    =         0

          endin
</CsInstruments>
<CsScore>
i 1999 0 8  ; stops after 8 seconds
f 1 0 1024 10 1 .2  ; .3 ; SINE ish
f 2 0 1024 7 1 1024 -1  ; SAW
f 3 0 1024 7 1 512 1 0 -1 512 -1  ; SQUARE
f 4 0 512 7 1 512 -1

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
