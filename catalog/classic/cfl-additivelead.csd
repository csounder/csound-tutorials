<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-additivelead.csd: Additive Lead
; Iain McCurdy, Colman O'Reilly. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ;  Additive 30 Lead
; ;  based on the QuteCsound Example:
; ;  "Harmonic Additive Synthesis 1"
; ;  by Iain McCurdy
; ; Adaptation for CsoundForLive by Colman O'Reilly
; ; www.csoundforlive.com
gkampatt  init      0           ; Envelope: Attack
gkampattlev init      0         ; Envelope: Attack level
gkampdec  init      0           ; Envelope: Decay 1
gkampdeclev init      0         ; Envelope: Decay level
gkampdec2 init      0           ; Envelope: Decay 2
gkampslev init      0           ; Envelope: Sustain
gkamprel  init      0           ; Envelope: Release
gkmoddel  init      0           ; Delay time, 0 to 3
gkmodrise init      0           ; Rise time, 0 to 5
gkPartAmp1 init      1          ; Partials: 1, 0 to 1
gkPartAmp2 init      0.5        ; Partials: 2, 0 to 1
gkPartAmp3 init      0.33333    ; Partials: 3, 0 to 1
gkPartAmp4 init      0.25       ; Partials: 4, 0 to 1
gkPartAmp5 init      0.2        ; Partials: 5, 0 to 1
gkPartAmp6 init      0.166667   ; Partials: 6, 0 to 1
gkPartAmp7 init      0.14       ; Partials: 7, 0 to 1
gkPartAmp8 init      0.125      ; Partials: 8, 0 to 1
gkPartAmp9 init      0.11       ; Partials: 9, 0 to 1
gkPartAmp10 init      0         ; Partials: 10, 0 to 1
gkPartAmp11 init      0.090909  ; Partials: 11, 0 to 1
gkPartAmp12 init      0.083333  ; Partials: 12, 0 to 1
gkPartAmp13 init      0.076923  ; Partials: 13, 0 to 1
gkPartAmp14 init      0.071429  ; Partials: 14, 0 to 1
gkPartAmp15 init      0.066667  ; Partials: 15, 0 to 1
gkPartAmp16 init      0.0625    ; Partials: 16, 0 to 1
gkPartAmp17 init      0.058824  ; Partials: 17, 0 to 1
gkPartAmp18 init      0.055556  ; Partials: 18, 0 to 1
gkPartAmp19 init      0.052632  ; Partials: 19, 0 to 1
gkPartAmp20 init      0.05      ; Partials: 20, 0 to 1
gkPartAmp21 init      0.0605    ; Partials: 21, 0 to 1
gkPartAmp22 init      0.045455  ; Partials: 22, 0 to 1
gkPartAmp23 init      0.055909  ; Partials: 23, 0 to 1
gkPartAmp24 init      0.041667  ; Partials: 24, 0 to 1
gkPartAmp25 init      0.04      ; Partials: 25, 0 to 1
gkPartAmp26 init      0.038462  ; Partials: 26, 0 to 1
gkPartAmp27 init      0.037037  ; Partials: 27, 0 to 1
gkPartAmp28 init      0.035714  ; Partials: 28, 0 to 1
gkPartAmp29 init      0.034483  ; Partials: 29, 0 to 1
gkPartAmp30 init      0.033333  ; Partials: 30, 0 to 1
gkmodrate init      1.001       ; Modulation rate, 0.001 to 20.001
gkvibdep  init      0           ; Vibrato depth, 0 to 0.1
gktremdep init      0.1         ; Tremolo depth, 0 to 0.5
gkfqstart init      20000       ; Filter: Start, 20 to 20000
gkfqtime  init      1           ; Filter: Duration, 0.01 to 5
gkfqend   init      20000       ; Filter: End, 20 to 20000
gklfotype init      1           ; LFO: Shape, 0 to 5
gkspread  init      0.5         ; Spread, 0 to 1
gkdetune  init      0           ; Detune, -0.5 to 0.5
gklfoamp  init      2.86        ; LFO: Amplitude, 0 to 50
gklforate init      5.22        ; LFO: Rate, 0 to 20
gkq       init      0           ; Q, 0 to 0.99
gkcenttmp init      0           ; Cents, -100 to 100
gksemi    init      0           ; Semitones, -12 to 12
gkatt     init      0.01        ; Envelope 2: Attack, 0.01 to 1
gkdec     init      1           ; Envelope 2: Decay, 0 to 1
gksus     init      0.4         ; Envelope 2: Sustain, 0 to 1
gkrel     init      0.01        ; Envelope 2: Release, 0 to 3
gkporttime init      0.01       ; Glide, 0 to 0.5

; Original effective GUI defaults in native channel units.

          seed      0

; schedkwhen max-count alone races when several MIDI notes arrive in one k-cycle.
          maxalloc  3, 1

gisine    ftgen     0, 0, 4096, 10, 1

          instr     1

gisine    ftgen     0, 0, 4096, 10, 1 ; A SINE WAVE

          endin

          instr     2
; ;Tuning Block:

gkbend    init      0           ; pitch bend
imidinn   =         p4
kcent     =         gkcenttmp * 0.01
gkfund1   =         cpsmidinn(imidinn + gksemi + kcent + gkbend)
gkfund2   =         cpsmidinn(imidinn + gksemi + kcent + gkdetune + gkbend)
giamp     =         1*p5/127    ; velocity
gkenv     madsr     i(gkatt), i(gkdec), i(gksus), i(gkrel)
          schedkwhen 1, 0, 1, 3, 0, 3600
          endin

          instr     3
kporttime linseg    0, (.01), 1, (1), 1
kporttime =         kporttime * gkporttime
kfrq1     portk     gkfund1, kporttime
kfrq2     portk     gkfund2, kporttime

; ;Monophonic Part:
kreltrig  release
gkinstrcount active    2
          if gkinstrcount!=0||kreltrig=1 kgoto GO
          turnoff
GO:
kPartAmp1 =         gkPartAmp1
kPartAmp2 =         gkPartAmp2
kPartAmp3 =         gkPartAmp3
kPartAmp4 =         gkPartAmp4
kPartAmp5 =         gkPartAmp5
kPartAmp6 =         gkPartAmp6
kPartAmp7 =         gkPartAmp7
kPartAmp8 =         gkPartAmp8
kPartAmp9 =         gkPartAmp9
kPartAmp10 =         gkPartAmp10
kPartAmp11 =         gkPartAmp11
kPartAmp12 =         gkPartAmp12
kPartAmp13 =         gkPartAmp13
kPartAmp14 =         gkPartAmp14
kPartAmp15 =         gkPartAmp15
kPartAmp16 =         gkPartAmp16
kPartAmp17 =         gkPartAmp17
kPartAmp18 =         gkPartAmp18
kPartAmp19 =         gkPartAmp19
kPartAmp20 =         gkPartAmp20
kPartAmp21 =         gkPartAmp21
kPartAmp22 =         gkPartAmp22
kPartAmp23 =         gkPartAmp23
kPartAmp24 =         gkPartAmp24
kPartAmp25 =         gkPartAmp25
kPartAmp26 =         gkPartAmp26
kPartAmp27 =         gkPartAmp27
kPartAmp28 =         gkPartAmp28
kPartAmp29 =         gkPartAmp29
kPartAmp30 =         gkPartAmp30

igainscale =         1

kmodrate  =         gkmodrate
kvibdep   =         gkvibdep
ktremdep  =         gktremdep

klfo      lfo       gklfoamp, gklforate, i(gklfotype)
kfilt     expseg    i(gkfqstart), i(gkfqtime), i(gkfqend), 6000, i(gkfqend)

kTremPhase =         .5
kmodenv   linseg    0, i(gkmoddel), 0, i(gkmodrise), 1, 1, 1
kvib      oscili    kvibdep*kmodenv, kmodrate, gisine
kvib      =         kvib + 1
ktrem     oscili    ktremdep*kmodenv, kmodrate, gisine, i(kTremPhase)
ktrem     =         1-(ktrem+ktremdep)
kfund1    =         kfrq1*kvib
kfund2    =         kfrq2*kvib
kamp      =         giamp*ktrem*gkenv

apart1    oscili    kamp*kPartAmp1, kfund1+klfo, gisine, -1
apart2    oscili    kamp*kPartAmp2, kfund1+(kfund1)+klfo, gisine, -1
apart3    oscili    kamp*kPartAmp3, kfund1+(kfund1*2)+klfo, gisine, -1
apart4    oscili    kamp*kPartAmp4, kfund1+(kfund1*3)+klfo, gisine, -1
apart5    oscili    kamp*kPartAmp5, kfund1+(kfund1*4)+klfo, gisine, -1
apart6    oscili    kamp*kPartAmp6, kfund1+(kfund1*5)+klfo, gisine, -1
apart7    oscili    kamp*kPartAmp7, kfund1+(kfund1*6)+klfo, gisine, -1
apart8    oscili    kamp*kPartAmp8, kfund1+(kfund1*7)+klfo, gisine, -1
apart9    oscili    kamp*kPartAmp9, kfund1+(kfund1*8)+klfo, gisine, -1
apart10   oscili    kamp*kPartAmp10, kfund1+(kfund1*9)+klfo, gisine, -1
apart11   oscili    kamp*kPartAmp11, kfund1+(kfund1*10)+klfo, gisine, -1
apart12   oscili    kamp*kPartAmp12, kfund1+(kfund1*11)+klfo, gisine, -1
apart13   oscili    kamp*kPartAmp13, kfund1+(kfund1*12)+klfo, gisine, -1
apart14   oscili    kamp*kPartAmp14, kfund1+(kfund1*13)+klfo, gisine, -1
apart15   oscili    kamp*kPartAmp15, kfund1+(kfund1*14)+klfo, gisine, -1
apart16   oscili    kamp*kPartAmp16, kfund2+(kfund2*15)+klfo, gisine, -1
apart17   oscili    kamp*kPartAmp17, kfund2+(kfund2*16)+klfo, gisine, -1
apart18   oscili    kamp*kPartAmp18, kfund2+(kfund2*17)+klfo, gisine, -1
apart19   oscili    kamp*kPartAmp19, kfund2+(kfund2*18)+klfo, gisine, -1
apart20   oscili    kamp*kPartAmp20, kfund2+(kfund2*19)+klfo, gisine, -1
apart21   oscili    kamp*kPartAmp21, kfund2+(kfund2*20)+klfo, gisine, -1
apart22   oscili    kamp*kPartAmp22, kfund2+(kfund2*21)+klfo, gisine, -1
apart23   oscili    kamp*kPartAmp23, kfund2+(kfund2*22)+klfo, gisine, -1
apart24   oscili    kamp*kPartAmp24, kfund2+(kfund2*23)+klfo, gisine, -1
apart25   oscili    kamp*kPartAmp25, kfund2+(kfund2*24)+klfo, gisine, -1
apart26   oscili    kamp*kPartAmp26, kfund2+(kfund2*25)+klfo, gisine, -1
apart27   oscili    kamp*kPartAmp27, kfund2+(kfund2*26)+klfo, gisine, -1
apart28   oscili    kamp*kPartAmp28, kfund2+(kfund2*27)+klfo, gisine, -1
apart29   oscili    kamp*kPartAmp29, kfund2+(kfund2*28)+klfo, gisine, -1
apart30   oscili    kamp*kPartAmp30, kfund2+(kfund2*29)+klfo, gisine, -1

aout1     =         apart1 + apart2 + apart3 + apart4 + apart5 + apart6 + apart7 + apart8 + apart9 + apart10 + apart11 + apart12 + apart13 + apart14 + apart15
aout2     =         apart16 + apart17 + apart18 + apart19 + apart20 + apart21 + apart22 + apart23 + apart24 + apart25 + apart26 + apart27 + apart28 + apart29 + apart30

aoutA     moogladder aout1, kfilt, gkq
aoutB     moogladder aout2, kfilt, gkq

aout1     balance   aoutA, aout1
aout2     balance   aoutB, aout2

; ;Spread Section:
aoutL     =         ((aout1 * gkspread) + (aout2 * (1 - gkspread))) *.5
aoutR     =         ((aout1 * (1-gkspread)) + (aout2 * gkspread))   *.5
          outs      aoutL * igainscale, aoutR * igainscale
          endin
</CsInstruments>
<CsScore>
i 1 0 7.5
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
