<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-legato-sine.csd: Legato with a Sine
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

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

gkFreqCC  init      63.5                               ; controller 70, 0 to 127
gkMdwhl   init      0                                  ; controller 1, 0 to 127
icps      =         cpsmidinn(p4)
iamp      =         p5/127
giamp     =         iamp
gkcps     =         icps                               ; set global variable for oscillator frequency to MIDI freq.
; coexisting notes are piled up so that the lasat note played will dictate the value of gkcps

; only turn instr 2 on for the first note of a legato phrase
          if active:i(p1) == 1 then
          turnon    2
          endif

          endin

          instr     2

irvbgain  =         0.1

kGS       gainslider gkMdwhl
kVibdpth  scale     kGS, 0.05, 0

kRate     =         10
kRtRnge   scale     kGS, kRate, 0
kVib      poscil    kVibdpth, kRtRnge

kporttime =         0.02
kport     =         kporttime * linseg:k(0, 0.001, 1)  ; change 0.05 for longer or shorter portamento times
kcps      portk     gkcps, kport
aEnv      linsegr   0, 0.1, giamp, 4, giamp/6, 0.1, 0
a1        poscil    aEnv, kcps*(1+kVib), 2
a1        *=        linsegr:a(0, 0.01, 1, 0.01, 0)

; FILTER

icf       =         15000*giamp
iatt      =         0.1
idec      =         4
islev     =         icf*0.3
irel      =         0.1
kres      =         0.1
kcf       linsegr   0.01, iatt, icf, idec, islev, irel, 0.001

aFilt1    moogladder a1, kcf, kres

kgainslider gainslider gkFreqCC
kscaled   scale2    kgainslider, 20, 20000, 0, 1, 0.01

aFilt2    moogvcf2  aFilt1, kscaled, 0.1

          outs      aFilt2*3.8, aFilt2*3.8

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

          outs      aL*3.8, aR*3.8

gaOutL    =         0
gaOutR    =         0

          endin
</CsInstruments>
<CsScore>
i 1999 0 8  ; stops after 8 seconds
f 1 0 1024 10 1  ; .8 .3 ; SINE ish
f 2 0 1024 7 1 1024 -1  ; SAW
f 3 0 1024 7 1 512 1 0 -1 512 -1  ; SQUARE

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
