<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-dseq-first.csd: A Drum Machine You Can Read
; Jacob Joaquin. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Instrument Definitions

; dseq drum pattern event generator
          instr     1
itempo    =         p3            ; You should set p3 to 1 in the score.
iinstr    =         p4            ; The instrument to generate events for.
Spattern  strget    p5            ; A drum pattern string.
ilength   strlen    Spattern      ; Length of the pattern.
iSindex   =         0             ; Points to the current string index.
itime     =         0             ; Position in time, relative to the pattern.
iresolution =         1 / 16 * 4  ; Defaults to a sixteenth note.

Spattern  strlower  Spattern      ; Converts all letters to lower case.

begin:
Schar     strsub    Spattern, iSindex, iSindex + 1

icompare  strcmp    Schar, "."
          if( icompare == 0 ) igoto stringdot

icompare  strcmp    Schar, " "
          if( icompare == 0 ) igoto stringspace

ic_0      strchar   "0"
ic_9      strchar   "9"
ic_a      strchar   "a"
ic_f      strchar   "f"
ic_x      strchar   Schar
          if( ( ic_x >= ic_0 && ic_x <= ic_9 ) || ( ic_x >= ic_a && ic_x <= ic_f ) ) igoto stringx

icompare  strcmp    Schar, "r"
          if( icompare == 0 ) igoto stringr

          igoto advanceSindex

stringdot:
itime     =         itime + iresolution

          igoto advanceSindex

stringspace:
          igoto advanceSindex

stringx:
Svalue    strcpy    "0x0"
Svalue    strcat    Svalue, Schar
ivalue    strtol    Svalue
ivalue    =         ivalue / 15
          schedule  iinstr, itime * itempo, 1, ivalue
itime     =         itime + iresolution

          igoto advanceSindex

stringr:
Ssub_r    strcpy    ""

get_r:
iSindex   =         iSindex + 1
Schar     strsub    Spattern, iSindex, iSindex + 1

icompare  strcmp    Schar, " "
          if( icompare == 0 ) igoto continue_r

icompare  strcmp    Schar, "t"
          if( icompare == 0 ) igoto continue_t

icompare  strcmp    Schar, "d"
          if( icompare == 0 ) igoto continue_d

Ssub_r    strcat    Ssub_r, Schar

          igoto get_r

continue_r:
ivalue    strtol    Ssub_r
iresolution =         1 / ivalue * 4

          igoto advanceSindex

continue_t:
ivalue    strtol    Ssub_r
iresolution =         1 / ivalue * 2 / 3 * 4

          igoto advanceSindex

continue_d:
Ssub_d    strcpy    ""

get_d:
iSindex   =         iSindex + 1
Schar     strsub    Spattern, iSindex, iSindex + 1

icompare  strcmp    Schar, " "
          if( icompare == 0 ) igoto continue_d2

Ssub_d    strcat    Ssub_d, Schar

          igoto get_d

continue_d2:
ivalue    strtol    Ssub_r
ivalue2   strtol    Ssub_d
iresolution =         1 / ivalue / ivalue2 * 4

          igoto advanceSindex

advanceSindex:
iSindex   =         iSindex + 1
          if( iSindex < ilength ) igoto begin
          endin

; Kick Drum
          instr     2
idur      =         p3
iamp      =         p4
kenv1     expseg    900, 0.01, 50, idur - 0.01, 20
asig1     oscil3    1, kenv1, 1
kenv2     line      1, idur, 0
asig1     =         asig1 * kenv2
asig2     gauss     1
kenv5     expseg    800, 0.1, 50, idur - 0.1, 20
asig2     tone      asig2, kenv5
amix      =         asig1 + asig2
kenv5     expseg    500, 0.05, 60, idur - 0.05, 20
amix      rezzy     amix, kenv5, 10
kenv6     linseg    50, idur, 20
aosc      oscil3    1, kenv6, 1
kenv4     expseg    2, 0.15, 1, idur - 0.15, 1
kenv4     =         kenv4 - 1
amix      =         ( amix * 0.8 + aosc  * 1.2 ) * kenv4 * iamp
          outall    amix * .253 * iamp
          endin

; Snare Drum
          instr     3
idur      =         p3
idynamic  =         p4
atri      oscil3    1, 111 + idynamic * 5, 2
areal, aimag hilbert   atri
ifshift   =         175
asin      oscil3    1, ifshift, 1
acos      oscil3    1, ifshift, 1, .25
amod1     =         areal * acos
amod2     =         aimag * asin
ashift1   =         ( amod1 + amod2 ) * 0.7
ifshift2  =         224
asin      oscil3    1, ifshift2, 1
acos      oscil3    1, ifshift2, 1, .25
amod1     =         areal * acos
amod2     =         aimag * asin
ashift2   =         ( amod1 + amod2 ) * 0.7
kenv1     linseg    1, 0.15, 0, idur - 0.15, 0
ashiftmix =         ( ashift1 + ashift2 ) * kenv1
aosc1     oscil3    1, 180, 1
aosc2     oscil3    1, 330, 1
kenv2     linseg    1, 0.08, 0, idur - 0.08, 0
aoscmix   =         ( aosc1 + aosc2 ) * kenv2
anoise    gauss     1
anoise    butterhp  anoise, 2000
anoise    butterlp  anoise, 3000 + idynamic * 3000
anoise    butterbr  anoise, 4000, 200
kenv3     expseg    2, 0.15, 1, idur - 0.15, 1
anoise    =         anoise * ( kenv3 - 1 )
amix      =         aoscmix + ashiftmix + anoise * 4
          outall    amix * .253 * idynamic
          endin

; Hihat
          instr     4
idur      =         p3
idynamic  =         p4
ifreq     =         125 + ( 2 * idynamic )
a1        oscil     1, ifreq * 1, 5
a2        oscil     1, ifreq * 2.333, 5
a3        oscil     1, ifreq * 3.578, 5
a4        oscil     1, ifreq * 5.123, 5
a5        oscil     1, ifreq * 7.632, 5
a6        oscil     1, ifreq * 9.843, 5
amix      =         a1 + a2 + a3 + a4 + a5 + a6
idecay1   =         0.08 + ( 0.03 * ( 1 - idynamic ) )
kenv1     expseg    1, 0.01, 2, idecay1, 1, idur - idecay1 - 0.01, 1
kenv1     =         kenv1 - 1
amix      =         amix * kenv1
idecay2   =         0.11 + 0.05 * idynamic
kenv2     linseg    1, idecay2, 0, idur - idecay2, 0
anoise    gauss     1
amix      =         ( anoise * kenv2 ) + amix * 0.5
amix      butterhp  amix, 7000
amix      butterlp  amix, 9000 + idynamic * 3000
          outall    amix * .253 * idynamic
          endin
</CsInstruments>
<CsScore>
; Instrument Definitions

; f-tables

f 1 0 65536 10 1
f 2 0 8192 -7 -1 4096 1 4096 -1
f 3 0 8192 -7 -1 8192 1
f 5 0 8192 -7 1 200 1 0 -1 7912 -1

; Set Tempo

t 0 90

; dseq pattern event generator

; Classic Rock Beat

i 1 0 1 4 "f.f.  f.f.  f.f.  f.f."
i 1 0 1 3 "....  f...  ....  f..."
i 1 0 1 2 "f...  ....  f.f.  ...."

; Classic Rock Beat with upper case letters

i 1 4 1 4 "F.F.  F.F.  F.F.  F.F."
i 1 4 1 3 "....  F...  ....  F..."
i 1 4 1 2 "F...  ....  F.F.  ...."

; Classic rock beat with dynamics

i 1 8 1 4 "c.6.  a.6.  c.6.  a.6."
i 1 8 1 3 "....  8...  ....  8..a"
i 1 8 1 2 "8...  ....  c.a.  ...."

i 1 12 1 4 "r8 c6a6     c6      a   6 "
i 1 12 1 3 "r4 . 8      .   r16 8.  .a"
i 1 12 1 2 "r4 8 .   r8 a8      .   . "

i 1 16 1 4 "r8t f88   a88   f88   a88 "
i 1 16 1 3 "    ....  c...  ....  c..."
i 1 16 1 2 "    f...  ....  f...  ...."

i 1 20 1 4 "r4d3 f88   a88   f88   a88 "
i 1 20 1 3 "     ....  c...  ....  c..."
i 1 20 1 2 "     f...  ....  f...  ...."

i 1 24 1 4 "r4d4 aaaa r4d5 aaaaa r4d6 aaaaaa r4d7 aaaaaaa"
i 1 24 1 3 "     ....      f...       ....        f...   "
i 1 24 1 2 "     f...      ....       f..f        ....   "

; Dirt + H2O

i 1 28 1 4 "a...  a...  a...  a..."
i 1 28 1 3 "....  c...  ..c.  ...."
i 1 28 1 2 "f.f.  ..f.  f...  ...."

i 1 32 1 4 "a...  a...  a...  a..."
i 1 32 1 3 "....  c...  ..c.  ...."
i 1 32 1 2 "f.f.  ..f.  f...  ...."

e 36
</CsScore>
</CsoundSynthesizer>
