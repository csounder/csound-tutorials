<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3603.csd: A Cloud of Grains
; Matt Ingalls. From The Csound Book, CD-ROM chapter 36. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; A GRAIN
kenv      oscil1i   0, p4, p3, 2      ; ONE HALF OF A SINE FOR THE ENVELOPE
asig      foscili   kenv, cpsoct(p5), 1, 1.41, 1.5, 1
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
f2   0  1024  9 .5 1 0                               ; HALF A SINE
f11  0  1025  -7 1 1025 1                            ; INSTRUMENT MIN, INSTRUMENT MAX
f12  0  1025  -5 .05 1025 .004                       ; TIME TO THE NEXT NOTE MIN
f13  0  1025  -5 .1 1025 .008                        ; TIME TO THE NEXT NOTE MAX
f14  0  1025  -7 .02 1025 .05                        ; DURATION MIN
f15  0  1025  -7 .05 1025 .2                         ; DURATION MAX
f16  0  1025  -7 .03 1025 .03                        ; AMPLITUDE MIN
f17  0  1025  -7 .4 1025 .17                         ; AMPLITUDE MAX
f18  0  1025  -7 8 1025 6                            ; PITCH MIN
f19  0  1025  -7 8.1 1025 11                         ; PITCH MAX
f20  0  1025  -7 .4 1025 0                           ; PAN MIN
f21  0  1025  -7 .6 1025 1                           ; PAN MAX
f90  0  8     -2 0                                   ; THE SIX VALUES OF ONE NOTE
f80  0  16    -2 11 11 12 13 14 15 16 17 18 19 20 21 ; THE NUMBERS OF THE TWELVE TABLES

; ins  strt  dur  table  seed  quant  overlap  dist
i 10   0     20   80     7     0      1        1

; THE SAME LIMITS, MOSTLY NEAR THE MINIMUM
; ins  strt  dur  table  seed  quant  overlap  dist
i 10   22    12   80     8     0      1        4
f0 35
</CsScore>
</CsoundSynthesizer>
