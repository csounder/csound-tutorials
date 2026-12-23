<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 208a.csd: The Same Instrument as It Was Printed
; Jon Christopher Nelson. From The Csound Book, chapter 2. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     208                      ; AM/FM
idur      =         p3
iamp      =         p4
icarfrq   =         p5
imodfrq   =         p6
aenv      expseg    .0000003, idur*.1, iamp, idur*.8, iamp*.75, idur*.1, .0000003
i1        =         p7*imodfrq               ; P7=MOD. INDEX START
i2        =         p8*imodfrq               ; P8=MOD. INDEX END
adev      line      i1, idur, i2             ; MODULATION FREQUENCY
aindex    line      p7, idur, p8             ; MODULATION INDEX
; R VALUE ENVELOPE: P9-P10 = EXP. PARTIAL STRENGTH PARAMETER START AND END
ar        linseg    1, .1, p9, p3-.2, p10, .1, 1
amp1      =         (aindex*(ar+(1/ar)))/2
afmod     oscili    amp1, imodfrq, 1         ; FM MODULATOR (SINE)
atab      =         (aindex*(ar-(1/ar)))/2   ; INDEX TO TABLE
alook     tablei    atab, 37                 ; TABLE LOOKUP TO GEN12
aamod     oscili    atab, adev,    2         ; AM MODULATOR (COSINE)
aamod     =         (exp(alook+aamod))*aenv
acar      oscili    aamod, afmod+icarfrq, 1  ; AFM (CARRIER)
asig      balance   acar, aenv
          outall    asig
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1     ; sine
f2   0  8192  9 1 1 90 ; cosine: a sine that starts at 90 degrees
f37  0  1024  -12 40   ; log of a modified Bessel function, 0 to 40

; four settings
; ins  strt  dur  amp    car   mod  ndx1  ndx2  r1  r2
i 208  0     2    0.09   800   800  1     6     .1  2
i 208  +     .    .      1900  147  8     1     4   .2
i 208  .     .    .      1100  380  2     9     .5  2
i 208  .     10   .      100   100  11    3     .2  5
s
; eight notes between two settings
; ins  strt  dur  amp    car   mod  ndx1  ndx2  r1  r2
i 208  0     1    0.09   200   100  1     6     .1  2
i 208  +     .    <      <     <    <     <     <   <
i 208  +     .    .      <     <    <     <     <   <
i 208  +     .    .      <     <    <     <     <   <
i 208  +     .    .      <     <    <     <     <   <
i 208  +     .    .      <     <    <     <     <   <
i 208  +     .    .      <     <    <     <     <   <
i 208  +     10   0.15   800   800  9     1     .9  6
s
; six at once
; ins  strt  dur  amp    car   mod  ndx1  ndx2  r1  r2
i 208  0     11   0.09   50    51   1     6     .1  2
i 208  1     9    0.024  700   401  1     6     .1  2
i 208  2     8    .      900   147  8     1     4   .2
i 208  3     7    .      1100  381  2     9     .5  2
i 208  4     6    .      200   102  11    3     .2  5
i 208  5     6    .      800   803  9     1     .9  6
</CsScore>
</CsoundSynthesizer>
