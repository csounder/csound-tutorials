<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-drum-patterns.csd: Drum Patterns Written as Text
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Macros, Instrument Numbers

; dseq drum pattern event generator
          instr     1
ispb      =         p3            ; Seconds per beat. Set to 1 in score.
iinstr    =         p4            ; The instrument to generate events for
ithru1    =         p5            ; Generic parameter passed to iinstr
ithru2    =         p6            ; Generic parameter passed to iinstr
ithru3    =         p7            ; Generic parameter passed to iinstr
ithru4    =         p8            ; Generic parameter passed to iinstr
ithru5    =         p9            ; Generic parameter passed to iinstr
Spattern  strget    p10           ; Morse code to parse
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

; Schedule i-event
          schedule  iinstr, itime * ispb, 0.00001, ispb, iresolution, ivalue, ithru1, ithru2, ithru3, ithru4, ithru5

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

          instr     2
idur      =         p3
inull     =         p4
inull     =         p5
ivalue    =         p6
iamp      =         p7 * ( ivalue / 15 ) * 0dbfs
ifreq     =         p8
ifreqr    =         p9 * ifreq
idecay    =         p10
itrans    =         p11 * 0.25    ; Range 0 - 1

; Extend time of instrument
          xtratim   idecay - idur

; Envelopes
apitch    expon     ifreq, idecay, ifreqr
aamp      line      iamp, idecay, 0

; Sine Oscillator w/ initial click transient
a1        poscil    aamp, apitch, 1, itrans

; Output Audio
          outs      a1*.87, a1*.87
          endin

          instr     3
idur      =         p3            ; Duration. Should be a very low value, i.e. 0.0001
inull     =         p4
inull     =         p5
ivalue    =         p6
iamp      =         p7 * ( ivalue / 15 ) * 0dbfs * 0.5
inull     =         p8
inull     =         p9
inull     =         p10
inull     =         p11

ifixedDur =         0.35

; Extend time of instrument
          xtratim   ifixedDur - idur

kenv1     expseg    900, 0.01, 50, ifixedDur - 0.01, 44
asig1     oscil3    1, kenv1, 1
kenv2     line      1, ifixedDur, 0
asig1     =         asig1 * kenv2
asig2     gauss     1
kenv5     expseg    800, 0.1, 50, ifixedDur - 0.1, 44
asig2     tone      asig2, kenv5
amix      =         asig1 + asig2
kenv5     expseg    500, 0.05, 60, ifixedDur - 0.05, 44
amix      rezzy     amix, kenv5, 10
kenv6     linseg    55, ifixedDur, 44
aosc      oscil3    1, kenv6, 1
kenv4     expon     2, ifixedDur, 1
kenv4     =         kenv4 - 1
amix      =         ( amix * 0.8 + aosc  * 1.2 ) * kenv4 * iamp
          outs      amix*.87, amix*.87
          endin

          instr     4
idur      =         p3            ; Duration. Should be a very low value, i.e. 0.0001
inull     =         p4
inull     =         p5
ivalue    =         p6 / 15
iamp      =         p7 * 0.5 * ivalue * 0dbfs
inull     =         p8
inull     =         p9
inull     =         p10
inull     =         p11
; Extend time of instrument
          xtratim   1 - idur
idur      =         1
atri      oscil3    1, 111 + ivalue * 5, 2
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
anoise    butterlp  anoise, 3000 + ivalue * 3000
anoise    butterbr  anoise, 4000, 200
kenv3     expseg    2, 0.15, 1, idur - 0.15, 1
anoise    =         anoise * ( kenv3 - 1 )
amix      =         aoscmix + ashiftmix + anoise * 4
amix      =         amix * iamp
          outs      amix*.87, amix*.87
          endin

          instr     5
idur      =         p3
inull     =         p4
inull     =         p5
ivalue    =         p6 / 15
iamp      =         p7 * ivalue * 0dbfs
idecay    =         p8
inull     =         p9
inull     =         p10
inull     =         p11

; Extend time of instrument
; idecay = 0.07
          xtratim   idecay - idur
idur      =         idecay

ifreq     =         125 + ( 2 * ivalue )
a1        oscil     1, ifreq * 1, 5
a2        oscil     1, ifreq * 2.333, 5
a3        oscil     1, ifreq * 3.578, 5
a4        oscil     1, ifreq * 5.123, 5
a5        oscil     1, ifreq * 7.632, 5
a6        oscil     1, ifreq * 9.843, 5
amix1     =         a1 + a2 + a5
amix2     =         a3 + a4 + a6

idecay1   =         0.08 + ( 0.03 * ( 1 - ivalue ) )
kenv1     expseg    2, 0.01, 2, 0, 1.6, idecay1, 1, idur - idecay1 - 0.01, 1
kenv1     =         kenv1 - 1
amix1     =         amix1 * kenv1
amix2     =         amix2 * kenv1

idecay2   =         0.11 + 0.05 * ivalue
kenv2     linseg    1, idecay2, 0, idur - idecay2, 0
anoise    gauss     1

amix1     =         ( anoise * kenv2 ) + amix1 * 0.5
amix1     butterhp  amix1, 7000
amix1     butterlp  amix1, 9000 + ivalue * 3000

amix2     =         ( anoise * kenv2 ) + amix2 * 0.5
amix2     butterhp  amix2, 7000
amix2     butterlp  amix2, 9000 + ivalue * 3000
amix1     =         amix1 * iamp
amix2     =         amix2 * iamp
          outs      amix1*.87, amix2*.87
          endin

          instr     6
idur      =         p3
inull     =         p4
inull     =         p5
ivalue    =         p6 / 15
iamp      =         p7 * ivalue * 0dbfs
isus      =         p8
ipan      =         p9
inull     =         p10
inull     =         p11

          xtratim   isus - idur
anoise1   gauss     iamp
anoise2   gauss     iamp
          outs      (anoise1 * sqrt( 1 - ipan ))*.87, (anoise2 * sqrt( ipan ))*.87
          endin

          instr     7
idur      =         p3
inull     =         p4
inull     =         p5
ivalue    =         p6 / 15
iamp      =         p7 * ivalue * 0dbfs
ifreq     =         p8
ifreqr    =         p9 * ifreq
itime     =         p10
ipan      =         p11

          xtratim   itime - idur

igate     =         0.002
kenv      linseg    0.333, igate, 0.333, 0, 0, itime - igate, 0
anoise1   gauss     kenv
anoise2   gauss     kenv
kenv2     expon     ifreq, itime, ifreqr
aosc      vco2      1, kenv2, 12
aenv      expon     iamp + 1, itime, 1
aenv      =         aenv - 1
asig1     =         ( aosc + anoise1 ) * aenv
asig2     =         ( aosc + anoise2 ) * aenv

          outs      (asig1 * sqrt( 1 - ipan ))*.87, (asig2 * sqrt( ipan ))*.87

          endin

          instr     8
idur      =         p3
inull     =         p4
inull     =         p5
ivalue    =         p6 / 15
iamp      =         p7 * ivalue * 0dbfs
itime     =         p8
isnap     =         p9
ipan      =         p10
inull     =         p11

          xtratim   itime - idur

anoise    randh     1, 15125
anoise    limit     anoise, -1, 1

alpf      butterlp  anoise, 4000

ahpf      butterhp  alpf, 2000

aenv      expon     2, itime, 1
alpf      =         alpf * ( aenv - 1 )
ahpf      =         ahpf * ( aenv - 1 )
amix      =         ( alpf + ahpf ) * iamp * 0.5

isnap     =         ( isnap < 1 ? 1 : isnap )
agate     linseg    isnap, 0.01, isnap, 0, 1, itime - 0.01, 1
amix      =         amix * agate / isnap

          outs      (amix * sqrt( 1 - ipan ))*.87, (amix * sqrt( ipan ))*.87
          endin

          instr     10
idur      =         p3
ispb      =         p4
ires      =         p5
ivalue    =         p6 / 15
iamp      =         p7 * ivalue * 0dbfs
itime     =         p8            ; 0.8 is good
ipunch    =         p9            ; 0.3 - 0.6 is good
itune     =         p10
isubtune  =         p11

ipunch    =         ( ipunch < 0.11 ? 0.11 : ipunch ) ; ensure ipunch is not less than 0.11
itime     =         ( itime < ipunch ? ipunch : itime ) ; ensure itime is not less than ipunch

          xtratim   itime - idur

; Transient
anoise    randh     1, 1000

itranstime =         0.008
aenv      linseg    1, itranstime, 1, 0, 0, itime - itranstime, 0
anoise    =         anoise * aenv * 0.025

; Punch
aenv3     linseg    1, ipunch * 0.25, 0.5, ipunch * 0.75, 0, itime - ipunch, 0
aoscil2   oscils    1, itune, 0
aoscil2   =         aoscil2 * aenv3

; Sub-tone
ifadein   =         0.1
aenv2     linseg    0, ifadein, 1, itime - ifadein, 0
aoscil    oscils    1, isubtune, 0
aoscil    =         aoscil * aenv2

amix      =         ( anoise + aoscil * 0.5 + aoscil2 ) * iamp
          outs      amix*.87, amix*.87
          endin

          instr     11
idur      =         p3
inull     =         p4
inull     =         p5
ivalue    =         p6 / 15
iamp      =         p7 * ivalue * 0dbfs
itable    =         p8
inull     =         p9
inull     =         p10
inull     =         p11

ipch      table     0, itable
ipch      =         cpspch( ipch )
ipchr     table     1, itable
ipchr     =         ipchr * ipch
indxstart table     2, itable
indxend   table     3, itable
itime     table     4, itable
ipan      table     5, itable

          xtratim   itime - idur

aenv      line      ipchr, itime, ipch
aenv2     expon     indxstart, itime, indxend
amod      oscil     aenv2, aenv, 1
acar      oscil     1, amod * ipch, 1
agate     linseg    1, itime - 0.01, 1, 0.01, 0

amix      =         acar * iamp * agate
          outs      (amix * sqrt( 1 - ipan ))*.87, (amix * sqrt( ipan ))*.87
          endin

          instr     12
idur      =         p3
inull     =         p4
inull     =         p5
ivalue    =         p6 / 15
iamp      =         p7 * ivalue * 0dbfs
ipchr     =         p8
itight    =         p9
isnap     =         p10
ipan      =         p11

isnap     =         ( isnap < 1 ? 1 : isnap )

id1       =         ( 0.0065 + rnd( 0.003 ) ) * itight
id2       =         ( 0.0085 + rnd( 0.003 ) ) * itight
id3       =         ( 0.0095 + rnd( 0.003 ) ) * itight

itime     =         0.155 + id3
          xtratim   itime - idur

anoise    noise     1, 0

ifreq     =         ( 2000 * ipchr ) * ( 2^(  rnd( 1 ) / 12 ) )
ires      =         ifreq * 0.3
abp       butbp     anoise, ifreq, ires

aenv      linseg    0, 0.001, 1, 0.032, 1, 0.308, 0, itime - 0.032 - 0.308, 0
alp       moogvcf   abp, ifreq * ( 1 + ivalue * 2.5 ) * aenv, 0

aenv      linseg    0, 0.001, isnap, 0.002, isnap, 0.002, 1, 0.15, 0, itime - 0.155, 0
aenv      =         aenv / isnap

alp       =         alp * aenv

adelay1   delay     aenv, id1
adelay2   delay     aenv * -1, id1 + id2
adelay3   delay     aenv, id1 + id2 + id3

amix      =         alp * aenv + alp * adelay1 + alp * adelay2 + alp * adelay3
amix      =         amix * iamp * 2
          outs      (amix * sqrt( 1 - ipan ))*.87, (amix * sqrt( ipan ))*.87
          endin

          instr     13
idur      =         p3
ispb      =         p4
ires      =         p5
ivalue    =         p6
iamp      =         p7 * 0dbfs
ibasepch  =         p8
inull     =         p9
inull     =         p10
inull     =         p11

ipch      =         cpspch( ibasepch + ( 0.01 * ivalue ) )
itime     =         ires * ispb + 0.25 * ispb
          xtratim   itime - idur
iatt      =         0.005
isus      =         0.0003
idec      =         0.05
irel      =         itime - ( iatt + isus + idec )
aenv      linseg    0, iatt, 1, isus, 1, idec, 0.6, irel, 0

iwave     =         2
asig      vco2      iamp, ipch, iwave, 0.01
asig2     vco2      iamp, ipch * 1.01, iwave, 0.1
asig3     vco2      iamp, ipch * 0.5, iwave, 0.3

agate     linseg    1, itime - 0.001, 1, 0.001, 0
asig      =         ( asig + asig2 + asig3 )
asig      moogladder asig, ipch * 6, 0.6
asig      =         asig * aenv * agate
ipan      =         rnd( 1 )
          outs      (asig * sqrt( 1 - ipan ))*.87, (asig * sqrt( ipan ))*.87
          endin

          instr     14
idur      =         p3            ; Initial duration of i-event. Typically one k-frame.
ispb      =         p4            ; Seconds per beat
ires      =         p5            ; The resolution of the beat. One beat = 1
ivalue    =         p6            ; Numeric value from dseq string. 0 - 15
ithru1    =         p7            ; Generic pass-thru paramter 1
ithru2    =         p8            ; Generic pass-thru paramter 2
ithru3    =         p9            ; Generic pass-thru paramter 3
ithru4    =         p10           ; Generic pass-thru paramter 4
ithru5    =         p11           ; Generic pass-thru paramter 5
itime     =         1             ; Actual duration is one second
          xtratim   itime - idur  ; Extend time of current i-event to one second

; Insert Synthesis Engine Here

          endin
</CsInstruments>
<CsScore>
; Tables

f 1 0 65537 10 1  ; Sine
f 2 0 8192 -7 -1 4096 1 4096 -1  ; Triangle
f 3 0 8192 -7 -1 8192 1  ; Saw up
f 5 0 8192 -7 1 200 1 0 -1 7912 -1

f 100 0 8 -2 4.02 3 32 2 0.2 0.45

; Macros

; Tempo

t 0 90

; dseq pattern event generator

; Classic Rock Beat

i 1 0 1 5 0.5 0.07 0 0 0 "f.f.  f.f.  f.f.  f.f."
i 1 0 1 4 0.5 0    0 0 0 "....  f...  ....  f..."
i 1 0 1 3 0.5 0    0 0 0 "f...  ....  f.f.  ...."

; Classic Rock Beat with upper case letters

i 1 4 1 5 0.5 0.07 0 0 0 "F.F.  F.F.  F.F.  F.F."
i 1 4 1 4 0.5 0    0 0 0 "....  F...  ....  F..."
i 1 4 1 3 0.5 0    0 0 0 "F...  ....  F.F.  ...."

; Classic rock beat with dynamics

i 1 8 1 5 0.5 0.07 0 0 0 "c.6.  a.6.  c.6.  a.6."
i 1 8 1 4 0.5 0    0 0 0 "....  8...  ....  8..a"
i 1 8 1 3 0.5 0    0 0 0 "8...  ....  c.a.  ...."

i 1 12 1 5 0.5 0.07 0 0 0 "r8 c6a6     c6      a   6 "
i 1 12 1 4 0.5 0    0 0 0 "r4 . 8      .   r16 8.  .a"
i 1 12 1 3 0.5 0    0 0 0 "r4 8 .   r8 a8      .   . "

i 1 16 1 5 0.5 0.07 0 0 0 "r8t f88   a88   f88   a88 "
i 1 16 1 4 0.5 0    0 0 0 "    ....  c...  ....  c..."
i 1 16 1 3 0.5 0    0 0 0 "    f...  ....  f...  ...."

i 1 20 1 5 0.5 0.07 0 0 0 "r4d3 f88   a88   f88   a88 "
i 1 20 1 4 0.5 0    0 0 0 "     ....  c...  ....  c..."
i 1 20 1 3 0.5 0    0 0 0 "     f...  ....  f...  ...."

i 1 24 1 5 0.5 0.07 0 0 0 "r4d4 aaaa r4d5 aaaaa r4d6 aaaaaa r4d7 aaaaaaa"
i 1 24 1 4 0.5 0    0 0 0 "     ....      f...       ....        f...   "
i 1 24 1 3 0.5 0    0 0 0 "     f...      ....       f..f        ....   "

; New Section
s

; Tempo

t 0 135

; Something else

i 1 0 1 13 0.6  5.07 0   0   0    "r1 0                   r2 7           3      "
i 1 0 1 12 1.0  1    1   1.5 0.65 "   .... f... ..b. f...    .... f... ..b. f..."
i 1 0 1 11 0.26 100  0   0   0    "   f... ..9. .... ..9.    f... ..9. ..3. ..9."
i 1 0 1 10 0.25 2    0.3 100 50   "   f                                         "

i 1 8 1 13 0.6  5.07 0   0   0    "r1 0                   r2 7           3      "
i 1 8 1 12 1.0  1    1   1.5 0.65 "   .... f... ..b. f...    .... f... ..b. f..."
i 1 8 1 11 0.26 100  0   0   0    "   f... ..9. .... ..9.    f... ..9. ..3. ..9."
i 1 8 1 10 0.25 2    0.3 100 50   "   f                                         "

i 1 16 1 13 0.6  5.07 0   0   0    "r1 0                   r2 7           3      "
i 1 16 1 12 1.0  1    1   1.5 0.65 "   .... f... ..b. f...    .... f... ..b. f..."
i 1 16 1 11 0.26 100  0   0   0    "   f... ..9. .... ..9.    f... ..9. ..3. ..9."
i 1 16 1 10 0.25 2    0.3 100 50   "   f                                         "

i 1 24 1 13 0.6  5.07 0   0   0    "r1 0                   r2 7           3      "
i 1 24 1 12 1.0  1    1   1.5 0.65 "   .... f... ..b. f...    .... f... ..b. f..."
i 1 24 1 11 0.26 100  0   0   0    "   f... ..9. .... ..9.    f... ..9. ..3. ..9."
i 1 24 1 10 0.25 2    0.3 100 50   "   f                                         "

i 1 32 1 13 0.3   5.07 0   0   0  "r1 0"
i 1 32 1 10 0.125 2    0.3 100 50 "   f"

e 40
</CsScore>
</CsoundSynthesizer>
