<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-organic.csd: ORGANic
; Matthew Hines, Colman O'Reilly. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ;  ORGANic
; ; by Matthew Hines
; ; Adapted by Matthew Hines and Colman O'Reilly
; ; www.matthewhines.com
; ; www.csoundforlive.com

gkos1     init      0     ; Oscillators: 1, 0 to 1
gkos2     init      0.75  ; Oscillators: 2, 0 to 1
gkos3     init      0     ; Oscillator 3 fundamental, 0 to 1
gkos4     init      0.25  ; Oscillators: 4, 0 to 1
gkos5     init      0.48  ; Oscillators: 5, 0 to 1
gkos6     init      0.13  ; Oscillators: 6, 0 to 1
gkos7     init      0.54  ; Oscillators: 7, 0 to 1
gkos8     init      0.02  ; Oscillators: 8, 0 to 1
gkos9     init      0     ; Oscillators: 9, 0 to 1
gkwave    init      1     ; Waveshape, 1 to 3
gkfco     init      18000 ; Filter: Cut off, 20 to 18000
gkQ       init      0     ; Filter: Resonance, 0 to 0.1
gklforate init      0.06  ; Phaser: Rate, 0 to 1
gkfeed    init      0.16  ; Phaser: Amount, 0 to 0.95
gkatt     init      0.005 ; Envelope: Attack, 0.001 to 6
gkdec     init      1     ; Envelope: Decay, 0.001 to 6
gksus     init      1     ; Envelope: Sustain, 0.001 to 6
gkrel     init      0.28  ; Envelope: Release, 0.031 to 6.03
gkspread  init      0.53  ; Spread, 0 to 1
gkdetune  init      0.02  ; Detune, -0.5 to 0.5
gkvoices  init      12    ; Number of voices, 1 to 16
gkcenttmp init      0     ; Cents, -100 to 100
gksemi    init      0     ; Semitones, -12 to 12
          seed      0

          turnon    1
          turnon    2
          instr     1999  ; the end
          event_i   "e", 0, 8
          endin

          instr     1

; ;Phaser LFO here to keep it in sync over multiple instances
gklfo     oscili    .9, gklforate, 1

          endin

; ; Voice "Stealing" Instrument
          instr     2
kinstr    init      3
kactive   active    kinstr
          if kactive > gkvoices then
          turnoff2  kinstr, 1, 0
          endif
          endin

          instr     3
iampfix   =         2.5
; ;Tuning Block:
imidinn   =         p4
gkbend    init      0     ; pitch bend

kcent     =         gkcenttmp * 0.01
; ; Oscillators
kfrq11    =         cpsmidinn(imidinn + gksemi + kcent - 12 + gkbend)
kfrq12    =         cpsmidinn(imidinn + gksemi + kcent - 5 + gkbend)
kfrq13    =         cpsmidinn(imidinn + gksemi + kcent + gkbend)
kfrq14    =         cpsmidinn(imidinn + gksemi + kcent + 12 + gkbend)
kfrq15    =         cpsmidinn(imidinn + gksemi + kcent + 19 + gkbend)
kfrq16    =         cpsmidinn(imidinn + gksemi + kcent + 24 + gkbend)
kfrq17    =         cpsmidinn(imidinn + gksemi + kcent + 28 + gkbend)
kfrq18    =         cpsmidinn(imidinn + gksemi + kcent + 31 + gkbend)
kfrq19    =         cpsmidinn(imidinn + gksemi + kcent + 36 + gkbend)
; ; Detuned Oscillators
kfrq21    =         cpsmidinn(imidinn + gksemi + kcent - 12 + gkdetune + gkbend)
kfrq22    =         cpsmidinn(imidinn + gksemi + kcent - 5 + gkdetune + gkbend)
kfrq23    =         cpsmidinn(imidinn + gksemi + kcent + gkdetune + gkbend)
kfrq24    =         cpsmidinn(imidinn + gksemi + kcent + 12 + gkdetune + gkbend)
kfrq25    =         cpsmidinn(imidinn + gksemi + kcent + 19 + gkdetune + gkbend)
kfrq26    =         cpsmidinn(imidinn + gksemi + kcent + 24 + gkdetune + gkbend)
kfrq27    =         cpsmidinn(imidinn + gksemi + kcent + 28 + gkdetune + gkbend)
kfrq28    =         cpsmidinn(imidinn + gksemi + kcent + 31 + gkdetune + gkbend)
kfrq29    =         cpsmidinn(imidinn + gksemi + kcent + 36 + gkdetune + gkbend)

iamp      =         1*p5/127

kenv      madsr     i(gkatt), i(gkdec), i(gksus), i(gkrel)

; ;Oscillators:
ao11      oscili    iamp*kenv*gkos1*.99, kfrq11, i(gkwave)
ao12      oscili    iamp*kenv*gkos2*.98, kfrq12, i(gkwave)
ao13      oscili    iamp*kenv*gkos3, kfrq13, i(gkwave)
ao14      oscili    iamp*kenv*gkos4*.97, kfrq14, i(gkwave)
ao15      oscili    iamp*kenv*gkos5*.96, kfrq15, i(gkwave)
ao16      oscili    iamp*kenv*gkos6*.95, kfrq16, i(gkwave)
ao17      oscili    iamp*kenv*gkos7*.94, kfrq17, i(gkwave)
ao18      oscili    iamp*kenv*gkos8*.93, kfrq18, i(gkwave)
ao19      oscili    iamp*kenv*gkos9*.92, kfrq19, i(gkwave)

ao21      oscili    iamp*kenv*gkos1*.99, kfrq21, i(gkwave)
ao22      oscili    iamp*kenv*gkos2*.98, kfrq22, i(gkwave)
ao23      oscili    iamp*kenv*gkos3, kfrq23, i(gkwave)
ao24      oscili    iamp*kenv*gkos4*.97, kfrq24, i(gkwave)
ao25      oscili    iamp*kenv*gkos5*.96, kfrq25, i(gkwave)
ao26      oscili    iamp*kenv*gkos6*.95, kfrq26, i(gkwave)
ao27      oscili    iamp*kenv*gkos7*.94, kfrq27, i(gkwave)
ao28      oscili    iamp*kenv*gkos8*.93, kfrq28, i(gkwave)
ao29      oscili    iamp*kenv*gkos9*.92, kfrq29, i(gkwave)

aout1     sum       ao11, ao12, ao13, ao14, ao15, ao16, ao17, ao18, ao19
aout2     sum       ao21, ao22, ao23, ao24, ao25, ao26, ao27, ao28, ao29

aoutL     =         ((aout1 * gkspread) + (aout2 * (1 - gkspread))) *.5
aoutR     =         ((aout1 * (1-gkspread)) + (aout2 * gkspread))   *.5

aoutLs    =         aoutL / 9
aoutRs    =         aoutR / 9

kfco      tonek     gkfco, 20
aoutLa    lpf18     aoutLs, kfco, gkQ*10, 0
aoutRa    lpf18     aoutRs, kfco, gkQ*10, 0

          if gklforate == 0 then
          outs      aoutLa*3, aoutRa*3

          else

aoutL     phaser1   aoutLa, gklfo * 2000, 6, gkfeed
aoutR     phaser1   aoutRa, gklfo * 2000, 6, gkfeed
          outs      (aoutL*iampfix)*3, (aoutR*iampfix)*3

          endif

          endin
</CsInstruments>
<CsScore>
i 1999 0 8  ; stops after 8 seconds
f 1 0 16384 10 1  ; sine
f 2 0 256 7 0 128 1 0 -1 128 0  ; saw
f 3 0 16384 9 1 3 0 3 1 0 9 0.3333 180  ; square-ish

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 3 0   0.57 48 100
i 3 0.6 0.57 55 80
i 3 1.2 0.57 60 90
i 3 1.8 0.57 63 85
i 3 2.4 0.57 67 95
i 3 3   0.57 72 110
i 3 3.6 0.57 70 90
i 3 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
