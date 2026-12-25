<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-moog-pwm.csd: Moog Filter and Pulse Width
; Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; turn default MIDI routing off

; route note events on channel 1 to instr 1

; Define MIDI controllers

          instr     midiSynth1

iamp      =         .5*p5/127
kcps      =         cpsmidinn(p4)

kvol      init      0.5    ; controller 21, 0 to 1
kvol      port      kvol, .01

kpwR      init      0.255  ; controller 22, .01 to .5
kpwR      port      kpwR, .01

kCut      init      2040   ; controller 23, 80 to 4000
kCut      port      kCut, .01

kRes      init      0.445  ; controller 24, .01 to .88
kRes      port      kRes, .01

klfo      oscil     .43, kpwR
klfo      =         klfo + .43

asigL     vco2      iamp, (kcps+rnd(.3))*1.01, 2, klfo, 1, .25
asigR     vco2      iamp, kcps+rnd(.3), 2, klfo, 1, .25

afiltL    moogvcf2  asigL, (kCut+rnd(10)), kRes+rnd(.1)
afiltR    moogvcf2  asigR, (kCut+rnd(20)), kRes+rnd(.1)

amixL     =         afiltL + asigL
amixR     =         afiltR + asigR

kgate     madsr     .01, .1, .7, .65

          outs      (amixL*kgate*kvol)*30, (amixR*kgate*kvol)*30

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
