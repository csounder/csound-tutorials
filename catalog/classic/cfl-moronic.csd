<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-moronic.csd: MORONic
; Matthew Hines, Colman O'Reilly. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ;  MORONic
; ; by Matthew Hines
; ; Adapted by Matthew Hines and Colman O'Reilly
; ; www.matthewhines.com
; ; www.csoundforlive.com
gkatt     init      0.01                                 ; Envelope: Attack, 0.005 to 6
gkdec     init      1                                    ; Envelope: Decay, 0 to 1
gksus     init      1                                    ; Envelope: Sustain, 0 to 1
gkrel     init      0.045                                ; Envelope: Release, 0.045 to 6.045
gkspread  init      0.5                                  ; Spread, 0 to 1
gkwave1   init      1                                    ; Waveshape 1, 1 to 3
gkwave2   init      1                                    ; Waveshape 2, 1 to 3
gkamp1    init      1                                    ; Filter: LFO depth, 0.001 to 1
gkamp2    init      1                                    ; Pitch: LFO depth, 0.001 to 10
gklforate1 init      0.03                                ; Filter: LFO rate, 0 to 10
gklforate2 init      0                                   ; Pitch: LFO rate, 0 to 10
gkfco     init      11516                                ; Filter: Cut off, 100 to 20000
gkQ       init      0                                    ; Filter: Resonance, 0 to 0.1
gkcenttmp init      0                                    ; Cents, -12 to 12
gksemi    init      0                                    ; Semitones, -12 to 12
gkporttime init      0                                   ; Pitch: Glide, 0 to 1

          maxalloc  3, 1
          instr     1999                                 ; the end
          event_i   "e", 0, 8
          endin

          instr     2
; ;Tuning Block:

gkbend    init      0                                    ; pitch bend
imidinn   =         p4
kcent     =         gkcenttmp * 0.01
gkfrq1    =         cpsmidinn(imidinn + gksemi + gkbend) ; VCO1 will only get semitone adjustments
gkfrq2    =         cpsmidinn(imidinn + kcent + gkbend)  ; VCO2 will only get cents adjustments

gkenv     madsr     i(gkatt), i(gkdec), i(gksus), i(gkrel)
          schedkwhen 1, 0, 1, 3, 0, 3600
          endin

          instr     3
gklfo2    lfo       gkamp2, gklforate2
gkenv     tonek     gkenv, 20
iamp      =         1

kporttime linseg    0, (.01), 1, (1), 1
kporttime =         kporttime * gkporttime
kfrq1     portk     gkfrq1, kporttime
kfrq2     portk     gkfrq2, kporttime

; ;Monophonic Part:
kreltrig  release
gkinstrcount active    2
          if gkinstrcount!=0||kreltrig=1 kgoto GO
          turnoff
GO:

; ;Oscillators Part:

          if gkwave1 == 1 then
kwave1    =         12
          elseif gkwave1 == 2 then
kwave1    =         2
          elseif gkwave1 == 3 then
kwave1    =         0
          endif

          if gkwave2 == 1 then
kwave2    =         12
          elseif gkwave2 == 2 then
kwave2    =         2
          elseif gkwave2 == 3 then
kwave2    =         0
          endif

kchange   changed   kwave1, kwave2
          if kchange == 1 then
          reinit    WAVE
          endif
WAVE:
aout1     vco2      iamp, kfrq1+gklfo2, i(kwave1), .5
aout2     vco2      iamp, kfrq2+gklfo2, i(kwave2), .5
          rireturn

aoutL     =         ((aout1 * gkspread) + (aout2 * (1 - gkspread))) *.5
aoutR     =         ((aout1 * (1-gkspread)) + (aout2 * gkspread))   *.5

klfo      lfo       .5*gkamp1, gklforate1
klfo      =         klfo + .5
; ;Resonant LPF Part:
kfco      tonek     gkfco, 10
klfo      tonek     klfo, 10
aout1     clfilt    aoutL, kfco*klfo, 0, 24
aout2     clfilt    aoutR, kfco*klfo, 0, 24

aout1r    reson     aout1, gkfco, 10
aout2r    reson     aout2, gkfco, 10
aout1r    balance   aout1r, aout1
aout2r    balance   aout2r, aout2
aoutL     =         (aout1 + aout1r*gkQ*10) *.5
aoutR     =         (aout2 + aout2r*gkQ*10) *.5
          outs      (aoutL*gkenv)*3.4, (aoutR*gkenv)*3.4
          endin
</CsInstruments>
<CsScore>
i 1999 0 8  ; stops after 8 seconds
f 1 0 4096 10 1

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
