<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3602.csd: The Generator and the String in One CSD
; Matt Ingalls. From The Csound Book, CD-ROM chapter 36. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; A SCHOTTSTAEDT STRING
iamp      =         p4
icps      =         cpsoct(p5)
; KEEP THE PAN BETWEEN 0 AND 1
ipanfac   =         (p6 > 1 ? 1 : p6)
ipanfac   =         (p6 < 0 ? 0 : ipanfac)
; FROM A STRAIGHT LINE TO A MORE NATURAL CURVE
ilpan     tablei    ipanfac, 5, 1
irpan     tablei    ipanfac, 4, 1
indx1     =         7.5/log(icps)
indx2     =         (8.5-log(icps))/(3+icps*1000)
indx3     =         1.25/sqrt(icps)
; VIBRATO
krnd      randi     .0075, 15
kvibe     oscil1i   0, .015, p3/4, 3  ; ENVELOPE FOR THE VIBRATO
kvib      oscili    krnd+kvibe, 5.5*kvibe, 1
; NOISE OF THE ATTACK
kgaten    oscil1i   0, iamp/5, .2, 2
krnd2     randi     kgaten, .2*icps
anoise    oscili    krnd2, 2000, 1
; MAIN UNIT
kgate     oscil1i   0, 1, .2, 2       ; ENVELOPE FOR THE INDEXES, FOR THE CHIFF
amod1     oscili    (kgate+indx1)*icps, icps, 1
amod2     oscili    (kgate+indx2)*3*icps, 3*icps, 1
amod3     oscili    (kgate+indx3)*4*icps, 4*icps, 1
amods     =         icps+amod1+amod2+amod3
asig      oscili    iamp, amods*(kvib+1), 1
asigs     linen     asig+anoise, .2, p3, .2
          outch     1, asigs*ilpan, 2, asigs*irpan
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
          prints    "i%d %7.3f %6.3f %5.3f %6.3f %5.3f\n", insno, iwhen, idur, iamp, ipitch, ipan
          event_i   "i", int(insno), iwhen, idur, iamp, ipitch, ipan
endif
istart    =         istart+(inext < .001 ? .001 : inext)
od
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1                                   ; SINE
f2   0  128   7 1 128 0                              ; LINE DOWN
f3   0  128   5 .01 128 1                            ; EXPONENTIAL CURVE UP
f4   0  8192  9 .25 1 0                              ; A QUARTER OF A SINE
f5   0  8192  9 .25 1 90                             ; A QUARTER OF A COSINE
f11  0  1025  -7 1 1025 1                            ; INSTRUMENT MIN, INSTRUMENT MAX, DURATION MIN, PAN MAX
f12  0  1025  -7 .8 1025 .405                        ; TIME TO THE NEXT NOTE MIN, TIME TO THE NEXT NOTE MAX
f13  0  1025  -7 10 1025 10                          ; DURATION MAX
f14  0  1025  -7 0 1025 0                            ; AMPLITUDE MIN, PAN MIN
f15  0  1025  -7 .18 1025 .18                        ; AMPLITUDE MAX
f16  0  1025  -7 8 1025 6                            ; PITCH MIN
f17  0  1025  -7 8 1025 10                           ; PITCH MAX
f90  0  8     -2 0                                   ; THE SIX VALUES OF ONE NOTE
f80  0  16    -2 11 11 12 12 11 13 14 15 16 17 14 11 ; THE NUMBERS OF THE TWELVE TABLES

; ins  strt  dur  table  seed  quant  overlap  dist
i 10   0     60   80     123   0      0        1
f0 60.5
</CsScore>
</CsoundSynthesizer>
