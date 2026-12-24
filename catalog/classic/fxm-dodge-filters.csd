<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-dodge-filters.csd: The Filters of Dodge's Book
; Russell Pinkston. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FILTDEMO Filter Demo Orchestra - from Dodge "Computer Music"
; Coded by Russell Pinkston, Director
; University of Texas at Austin Computer Music Studio
; NOTE:   To work correctly, the Recursive Filter Instruments
; (i7, i8 and i9) require kr = sr in this orchestra.

          instr     1                      ; PLAYBACK INSTRUMENT...
igain     =         p4                     ; ...UNMODIFIED...
kgate     expseg    igain, p3*.9, igain, p3*.1, .001
axn       diskin    "dl_break1.aif"        ; ; ...FOR COMPARISON
; axn     rand    10000     ; ...FOR COMPARISON
          outall    (axn*kgate)*.85
          endin

; Non-Recursive, All-Zero, Finite Impulse Response (FIR) Filters

          instr     2                      ; FIRST-ORDER LOW-PASS
igain     =         p4
kgate     expseg    igain, p3*.9, igain, p3*.1, .001
axn       diskin    "dl_break1.aif"        ;
; axn     rand    10000     ; ...FOR COMPARISON
axnminus1 delay1    axn                    ; SIGNAL DELAYED 1 SAMPLE
ayn       =         (.5* axn)+(.5* axnminus1) ; AVERAGE 2 SUCCESSIVE INPUTS
          outall    (ayn*kgate)*.85
          endin

          instr     3                      ; FIRST-ORDER HIGH-PASS
igain     =         p4
kgate     expseg    igain, p3*.9, igain, p3*.1, .001
axn       diskin    "dl_break1.aif"        ;
; axn     rand    10000     ; ...FOR COMPARISON
axnminus1 delay1    axn                    ; SIGNAL DELAYED 1 SAMPLE
ayn       =         (.5*axn)-(.5*axnminus1) ; DIFFERENCE OF 2 INPUTS
          outall    (ayn*kgate)*.85
          endin

          instr     4                      ; SECOND-ORDER NOTCH
igain     =         p4
kgate     expseg    igain, p3*.9, igain, p3*.1, .001
axn       diskin    "dl_break1.aif"        ; ; x(n)
; axn     rand    10000     ; ...FOR COMPARISON
axnminus1 delay1    axn                    ; x(n - 1)
axnminus2 delay1    axnminus1              ; x(n - 2)
ayn       =         (.5*axn)+(.5*axnminus2) ; y(n) = .5x(n) + .5x(n - 2)
          outall    (ayn*kgate)*.85
          endin

          instr     5                      ; SECOND-ORDER BAND-PASS
igain     =         p4
kgate     expseg    igain, p3*.9, igain, p3*.1, .001
axn       diskin    "dl_break1.aif"        ; x(n)
; axn     rand    10000     ; ...FOR COMPARISON
axnminus1 delay1    axn                    ; x(n - 1)
axnminus2 delay1    axnminus1              ; x(n - 2)
ayn       =         (.5*axn)-(.5* axnminus2) ; y(n) = .5x(n) - .5x(n - 2)
          outall    (ayn*kgate)*.85
          endin

          instr     6                      ; SECOND-ORDER ALL-ZERO BAND-REJECT
igain     =         p4                     ; page 206 figure, page 205 formula
i2pi      =         6.2831853
ibw       =         p6                     ; CALCULATE COEFFICIENTS...
icf       =         p5                     ; ...FROM CENTER FRQ (p5)...
ic2       =         exp(-i2pi*ibw/sr)      ; ...AND BANDWIDTH (p6)
ic1       =         (-4*ic2/(1+ic2))*cos(i2pi*icf/sr)
iD        =         1+ic1+ic2              ; D is the scaler
ia0       =         1/iD
ia1       =         ic1/iD
ia2       =         ic2/iD
kgate     expseg    igain, p3*.9, igain, p3*.1, .001
axn       diskin    "dl_break1.aif"        ; ; x(n)
; axn     rand    10000     ; ...FOR COMPARISON
axnminus1 delay1    axn                    ; x(n - 1)
axnminus2 delay1    axnminus1              ; x(n - 2)

; y(n)    =         a0x(n)   + a1x(n - 1) + a2x(n - 2)

ayn       =         (ia0*axn)+(ia1* axnminus1)+(ia2*axnminus2)
          outall    (ayn*kgate)*.85
          endin

; Recursive, All-Pole, Infinite Impulse Response (IIR) Filters
          instr     7                      ; FIRST-ORDER RECURSIVE
igain     =         p4                     ; LOW-PASS FILTER
i2pi      =         6.2831853              ; page 211 figure, p210 formula
ifc       =         p5                     ; CALCULATE COEFFICIENTS...
ic        =         2-cos(i2pi*ifc/sr)     ; ...FOR LOW-PASS FILTER...
ib        =         sqrt(ic*ic-1)-ic       ; ...FROM CUTOFF FRQ (p5)
ia        =         1+ib
kgate     expseg    igain, p3*.9, igain, p3*.1, .001
aynminus1 init      0                      ; INIT y(n - 1) TO 0
axn       diskin    "dl_break1.aif"        ; ; x(n)
; y(n)    =         ia*x(n)   - ib*y(n - 1)
ayn       =         (ia*axn)-(ib*aynminus1)
aynminus1 =         ayn
          outall    (ayn*kgate)*.85
          endin

          instr     8                      ; FIRST-ORDER RECURSIVE
igain     =         p4                     ; HIGH-PASS FILTER
i2pi      =         6.2831853              ; page 210 formula - figure p209
ifc       =         p5                     ; CALCULATE COEFFICIENTS...
ic        =         2+cos(i2pi*ifc/sr)     ; ...FOR HIGH-PASS FILTER...
ib        =         ic-sqrt(ic*ic-1)       ; ...FROM CUTOFF FRQ (p5)
ia        =         1-ib
kgate     expseg    igain, p3*.9, igain, p3*.1, .001
aynminus1 init      0                      ; INIT y(n - 1) TO 0
axn       soundin   "dl_break1.aif", 0, 4  ; x(n)
; y(n)    =         ia*x(n)   - ib*y(n - 1)
ayn       =         (ia*axn)-(ib*aynminus1)
aynminus1 =         ayn
          outall    (ayn*kgate)*.85
          endin

          instr     9                      ; SECOND-ORDER ALL-POLE
igain     =         (p4 == 0 ? 1 : p8)       ; BAND-PASS FILTER
i2pi      =         6.2831853              ; Formula p.211 Figure page 213
icf       =         p5                     ; CALCULATE COEFFICIENTS...
ibw       =         p6                     ; ... FOR BAND-PASS FILTER...
ib2       =         exp(-i2pi*ibw/sr)      ; ... FROM CENTER FRQ(p5)
ib1       =         -4*ib2/(1+ib2)*cos(i2pi*icf/sr)
ib1sqrd   =         ib1*ib1                ; ... AND BANDWIDTH (p6)
ib2sqrd   =         (1+ib2)*(1+ib2)
iscl1     =         (1-ib2)*sqrt(1-ib1sqrd/(4*ib2))
iscl2     =         sqrt((ib2sqrd-ib1sqrd)*((1-ib2)/(1+ib2)))
iscl      =         (p7 == 1 ? iscl1 : iscl2) ; 1 = PITCH, 2 = NOISE
kgate     expseg    igain, p3*.9, igain, p3*.1, .001
aprev1    init      0                      ; INIT y(n - 1) TO 0
aprev2    init      0                      ; INIT y(n - 2) TO 0
ainput    diskin    "dl_break1.aif"        ;
; y(n)    =         a0x(n)   - b1y(n - 1) - b2y(n - 2)
aoutput   =         (iscl*ainput)-(ib1*aprev1)-(ib2*aprev2)
aprev2    =         aprev1
aprev1    =         aoutput
          outall    (aoutput*kgate)*.85
          endin
</CsInstruments>
<CsScore>
; FILTERDEMO Score for Filter Demo Orchestra by Russell Pinkston

;   the original sound
i 1 0   2.15     1
s
;   first order lowpass
i 2 0     2.15  1
s
;   first order hipass
i 3 0     2.15  1
s
;   second order notch
i 4 0      2.15  1
s
;   second order bandpass
i 5 0      2.15  1
e

;   the original sound
i 1 0   2.15     1
s

s
;   second order notch p5(cf) p6(bw)
i 6 0      2.15  1     6300   2000
i 6 +      .     1     7500   1000
i 6 +      .     1     4200   600
i 6 +      .     1     2500   500
i 6 +      .     1     1500   400
i 6 +      .     .4    800    200
i 6 +      .     .4    500    100
e

;   the original sound
i 1 0   2.15     1
s

s
; first order recursive lowpass p5(cf)
i 7     0     2         1       5000
i 7     +     .         1       2000
i 7     +     .         1       1000
i 7     +     .         1       500
i 7     +     .         1       100
s

s
;   the original sound
i 1 0   2.15     1
s

s
; first order recursive hipass p5(cf)
i 8     0     2         1      18000
i 8     +     .         1      15000
i 8     +     .         1      10000
i 8     +     .         1      5000
i 8     +     .         1      500
s

s
;   the original sound
i 1 0   2.15     1
s

s
i 7 0 .5 1 1000 2
i 7 + .  1 >    2
i 7 + .  1 >    2
i 7 + .  1 >    2
i 7 + .  1 >    2
i 7 + .  1 >    2
i 7 + .  1 >    2
i 7 + .  1 >    2
i 7 + .  1 >    2
i 7 + .  1 10   2
s

s
;   the original sound
i 1 0   2.15     1
s

s
i 8 0 .5 1 10    2
i 8 + .  1 >     2
i 8 + .  1 >     2
i 8 + .  1 >     2
i 8 + .  1 >     2
i 8 + .  1 >     2
i 8 + .  1 >     2
i 8 + .  1 >     2
i 8 + .  1 >     2
i 8 + .  1 >     2
i 8 + .  1 20000 2
e

;   the original sound
i 1 0   2.15     1
s

s
; Second-Order All-Pole Filter (p5 = center freq, p6 = bandwidth, p7 = scaling for pitch)
i 9 0 2.15 0 1000 200 1 1
s

s
; Second-Order All-Pole Filter (p5 = center freq, p6 = bandwidth), p7= scaling for noise)
i 9 0 2.15 1 1000 200 2 .5
s

s
; Second-Order All-Pole Filter (p5 = center freq, p6 = bandwidth, p7 = scaling for pitch)
i 9 0 .5 0 200  20  1 1
i 9 + .  . >    >   . .
i 9 + .  . >    >   . .
i 9 + .  . >    >   . .
i 9 + .  . >    >   . .
i 9 + .  . >    >   . .
i 9 + .  . >    >   . .
i 9 + .  . >    >   . .
i 9 + .  . >    >   . .
i 9 + .  . 5000 100 . .
s

s
;   The original sound
i 1 0   2.15     1
s

s
; Second-Order All-Pole Filter (p5 = center freq, p6 = bandwidth), p7= scaling for noise)
i 9 0 .5 1 200  20  2 .4
i 9 + .  . >    >   . .
i 9 + .  . >    >   . .
i 9 + .  . >    >   . .
i 9 + .  . >    >   . .
i 9 + .  . >    >   . .
i 9 + .  . >    >   . .
i 9 + .  . >    >   . .
i 9 + .  . >    >   . .
i 9 + .  . 5000 100 . .
e

;   the original sound
i 1 0   2.15     1
s

s
t 0 320
; Second-Order All-Pole Filter (p5 = center freq, p6 = bandwidth, p7 = scaling for pitch)
i 9 0 .5 1 200   20  2 1.5
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . 10000 100 . .
e
</CsScore>
</CsoundSynthesizer>
