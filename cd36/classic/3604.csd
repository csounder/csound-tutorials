<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3604.csd: Random Chords, Random Orchestration
; Matt Ingalls. From The Csound Book, CD-ROM chapter 36. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; A SMALL BELL
kenv      expseg    p4, p3, p4*.001
kndx      expseg    3, p3, .1
asig      foscili   kenv, cpsoct(p5), 1, 2.76, kndx, 1
          outch     1, asig*sqrt(1-p6), 2, asig*sqrt(p6)
          endin

          instr     2                 ; A PLUCKED STRING
asig      pluck     p4*1.4, cpsoct(p5), cpsoct(p5), 0, 1
asig      linen     asig, 0, p3, .05
          outch     1, asig*sqrt(1-p6), 2, asig*sqrt(p6)
          endin

          instr     3                 ; AN ORGAN PIPE
kenv      linen     p4*.6, .03, p3, p3*.5
asig      oscili    kenv, cpsoct(p5), 3
          outch     1, asig*sqrt(1-p6), 2, asig*sqrt(p6)
          endin

          instr     10                ; GENERATE A GESTURE OF NOTES
; P4: THE TABLE WITH THE NUMBERS OF ALL THE OTHER TABLES
; P5: SEED.  P6: QUANTIZE THE STARTS, IN SECONDS, OR 0
; P7: 1 = NOTES CAN END AFTER THE GESTURE, 0 = THEY CANNOT
; P8: RANDOM DISTRIBUTION. 1 = EVEN, 2 OR MORE = MOSTLY NEAR THE MINIMUM
          seed      p5
istart    =         0
while istart < p3 do
iwhere    =         istart/p3         ; WHERE WE ARE IN THE GESTURE, 0 TO 1
; SIX PARAMETERS: INSTRUMENT, TIME TO THE NEXT NOTE, DURATION, AMPLITUDE, PITCH, PAN
iparam    =         0
while iparam < 6 do
imintab   table     iparam*2, p4
imaxtab   table     iparam*2+1, p4
imin      tablei    iwhere, imintab, 1
imax      tablei    iwhere, imaxtab, 1
irnd      random    0, 1
ivalue    =         imin+(imax-imin)*irnd^p8
          tableiw   ivalue, iparam, 90
iparam    =         iparam+1
od
insno     table     0, 90
inext     table     1, 90
idur      table     2, 90
iamp      table     3, 90
ipitch    table     4, 90
ipan      table     5, 90
iwhen     =         (p6 > 0 ? int(istart/p6+.5)*p6 : istart)
idur      =         (p7 == 0 && iwhen+idur > p3 ? p3-iwhen : idur)
if idur > .001 then
          event_i   "i", int(insno), iwhen, idur, iamp, ipitch, ipan
endif
istart    =         istart+(inext < .001 ? .001 : inext)
od
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1                                   ; SINE
f3   0  8192  10 1 .5 .3 .2 .1 .1                    ; SIX HARMONICS
f11  0  1025  -7 1 1025 1                            ; INSTRUMENT MIN, PAN MAX
f12  0  1025  -7 3.99 1025 3.99                      ; INSTRUMENT MAX
f13  0  1025  -7 .05 1025 .05                        ; TIME TO THE NEXT NOTE MIN
f14  0  1025  -7 .12 1025 .12                        ; TIME TO THE NEXT NOTE MAX
f15  0  1025  -7 .5 1025 2                           ; DURATION MIN
f16  0  1025  -7 1 1025 4                            ; DURATION MAX
f17  0  1025  -7 .06 1025 .06                        ; AMPLITUDE MIN
f18  0  1025  -7 .22 1025 .22                        ; AMPLITUDE MAX
f19  0  1025  -7 6 1025 6                            ; PITCH MIN
f20  0  1025  -7 10 1025 10                          ; PITCH MAX
f21  0  1025  -7 0 1025 0                            ; PAN MIN
f90  0  8     -2 0                                   ; THE SIX VALUES OF ONE NOTE
f80  0  16    -2 11 12 13 14 15 16 17 18 19 20 21 11 ; THE NUMBERS OF THE TWELVE TABLES

; WITHOUT QUANTIZE
; ins  strt  dur  table  seed  quant  overlap  dist
i 10   0     12   80     3     0      1        1

; QUANTIZED TO ONE SECOND: CHORDS
; ins  strt  dur  table  seed  quant  overlap  dist
i 10   15    24   80     3     1      1        1

; QUANTIZED TO A QUARTER OF A SECOND
; ins  strt  dur  table  seed  quant  overlap  dist
i 10   42    12   80     5     .25    1        1
f0 57
</CsScore>
</CsoundSynthesizer>
