<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-sub-synth-rcb.csd: A First Synth with Three Knobs
; Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     midiSynth1

iamp      =         .23*p5/127
kcps      =         cpsmidinn(p4)

kpwR      =         0.106457  ; controller 22, .01 to .5
kpwR      port      kpwR, .01

kCut      =         2827.09   ; controller 23, 80 to 4000
kCut      port      kCut, .01

kRes      =         0.18126   ; controller 24, .01 to .88
kRes      port      kRes, .01

kvol      =         0.944882  ; controller 21, 0 to 1
kvol      port      kvol, .01

klfo      oscil     .43, kpwR
klfo      =         klfo + .43

asigL     vco2      iamp, (kcps+rnd(.3))*1.01, 2, klfo, 1, .25
asigR     vco2      iamp, kcps+rnd(.3), 2, klfo, 1, .25

afiltL    moogvcf2  asigL, (kCut+rnd(10)), kRes+rnd(.1)
afiltR    moogvcf2  asigR, (kCut+rnd(20)), kRes+rnd(.1)

amixL     =         afiltL + asigL
amixR     =         afiltR + asigR

kgate     madsr     .01, .1, .7, .65

          outs      (amixL*kgate*kvol)*.82, (amixR*kgate*kvol)*.82

          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i "midiSynth1" 0   0.66 48 100
i "midiSynth1" 0.6 0.66 55 80
i "midiSynth1" 1.2 0.66 60 90
i "midiSynth1" 1.8 0.66 63 85
i "midiSynth1" 2.4 0.66 67 95
i "midiSynth1" 3   0.66 72 110
i "midiSynth1" 3.6 0.66 70 90
i "midiSynth1" 4.2 1.32 67 80
i "midiSynth1" 5.4 3    48 85
i "midiSynth1" 5.4 3    60 85
i "midiSynth1" 5.4 3    63 85
i "midiSynth1" 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
