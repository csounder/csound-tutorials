<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 705.csd: A Hierarchy of Cells
; Michael Gogins. From The Csound Book, CD-ROM chapter 7. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE REWRITING RULES OF THE GRAMMAR
          strset    10, "note transpose 12 transpose -4 note rest dynamics 2 transpose 2 note transpose -5 note note dyanmics .5 transpose -5 note rest"
          strset    11, "cell0 transpose 2 rest cell0 dynamics 0.9090909090909 transpose -2 cell0 transpose -5 dynamics 1.1 note transpose 5 note rest"
          strset    12, "cell1 transpose -5 cell1 transpose 5 note cell2"
          strset    13, "cell1 advance .375 transpose 3 cell1 transpose -3 cell3"
          strset    14, "cell3 transpose 6 advance 1.25 cell4 transpose -6 cell3"
          strset    15, "cell3 transpose 6 rest cell5 transpose -6 cell3"
          strset    16, "push push push instrument 1 pan -.5 cell5 pop transpose -12 intrument 3 pan 0 cell4 pop instrument 2 pan .5 cell4 pop transpose -12 instrument 3 cell5 transpose 12"
giins     init      1                 ; THE PEN: INSTRUMENT,
gistart   init      0                 ; START,
gilen     init      .125              ; LENGTH,
gikey     init      60                ; KEY,
gidb      init      60                ; DECIBELS,
gipan     init      0                 ; AND PAN
gistack   ftgen     90, 0, 1024, -2, 0 ; THE STACK OF PENS
gisp      init      0

          opcode    pen, 0, Sii       ; FOLLOWS A PROGRAM, ONE WORD AFTER ANOTHER
Sprog, idepth, iscale xin
next:
ipos      strindex  Sprog, " "
Sword     strsub    Sprog, 0, ipos
Sprog     strsub    Sprog, ipos+1, -1
Sfour     strsub    Sword, 0, 4
inum      =         0
          if        strcmp(Sfour, "cell") == 0 igoto rewrite
          if        strcmp(Sword, "note") == 0 igoto note
          if        strcmp(Sword, "rest") == 0 igoto rest
          if        strcmp(Sword, "push") == 0 igoto push
          if        strcmp(Sword, "pop") == 0 igoto pop
ipos      strindex  Sprog, " "        ; ALL THE OTHER WORDS HAVE A NUMBER
Snum      strsub    Sprog, 0, ipos
inum      strtod    Snum
Sprog     strsub    Sprog, ipos+1, -1
          if        strcmp(Sword, "instrument") == 0 then
giins     =         inum
          elseif    strcmp(Sword, "length") == 0 then
gilen     =         inum
          elseif    strcmp(Sword, "tempo") == 0 then
gilen     =         gilen/inum
          elseif    strcmp(Sword, "transpose") == 0 then
gikey     =         gikey+inum
          elseif    strcmp(Sword, "dynamics") == 0 then
gidb      =         gidb+inum
          elseif    strcmp(Sword, "pan") == 0 then
gipan     =         inum
          endif
          igoto     done
rewrite:                              ; REPLACE THE NAME OF THE CELL BY ITS RULE
          if        idepth > 0 then
Scell     strsub    Sword, 4, 5
icell     strtod    Scell
Srule     strget    icell+10
Srule     strcat    Srule, " "
          pen       Srule, idepth-1, iscale
          endif
          igoto     done
note:
          event_i   "i", giins, gistart*iscale, .9, 8+(gikey-60)/12, 66+(gidb-60)*.05, gipan
rest:
gistart   =         gistart+gilen
          igoto     done
push:
          tablew    giins, gisp, 90
          tablew    gistart, gisp+1, 90
          tablew    gilen, gisp+2, 90
          tablew    gikey, gisp+3, 90
          tablew    gidb, gisp+4, 90
          tablew    gipan, gisp+5, 90
gisp      =         gisp+6
          igoto     done
pop:
gisp      =         gisp-6
giins     table     gisp, 90
gistart   table     gisp+1, 90
gilen     table     gisp+2, 90
gikey     table     gisp+3, 90
gidb      table     gisp+4, 90
gipan     table     gisp+5, 90
done:
ilength   strlen    Sprog
          if        ilength > 0 igoto next
          endop

          instr     100               ; p4: ITERATIONS, p5: TIME SCALE
          pen       "length .75 push tempo .5 cell6 pop transpose 5 cell6 cell6 ", p4, p5
          endin

          instr     1               ; NELSON MARIMBA
ifreq     =         cpsoct(p4)
iattack   =         .02
irelease  =         p3
p3        =         iattack+irelease
iamp      =         ampdb(p5-80)*0.5
kform1    =         ifreq/2.1
kform2    =         kform1*2.1
k1        expseg    .000001, iattack, iamp, irelease, .000001
k2        linseg    1, iattack, 1, irelease, 4
k10       linseg    2.25, iattack, 3, irelease, 2 ; POWER TO PARTIALS
a1        gbuzz     k1*k2, ifreq, k10, 0, 35, 42
a4        reson     a1, kform2, kform2*.05, 1
a8        balance   a4, a1
          outch     1, a8*(1-p6)/2, 2, a8*(1+p6)/2
          endin

          instr     2
iattack   =         .012
irelease  =         .075
isustain  =         p3-(iattack+irelease)
          if        isustain > 0 goto longenvelope
isustain  =         .001
p3        =         iattack+isustain+irelease
longenvelope:
ifreq     =         cpsoct(p4)
iamp      =         ampdb(p5-80)*0.5
kenv      expseg    .00001, iattack, iamp, isustain, iamp, irelease, .00001
asig1     pluck     1, ifreq, ifreq*1.002, 0, 1
asig2     pluck     1, ifreq*1.003, ifreq, 0, 1
asig      =         (asig1+asig2)*kenv
          outch     1, asig*(.5-p6/2), 2, asig*(.5+p6/2)
          endin

          instr     3                 ; KELLEY HARPSICHORD
ifreq     =         cpsoct(p4)
iamp      =         ampdb(p5-80)*0.35
kenv      expon     iamp, p3, iamp*.001
aplk      pluck     iamp, ifreq, ifreq, 0, 1
aharp     oscil     kenv, ifreq, 46
asig      linen     aplk+aharp, 0, p3, .02
          outch     1, asig*(1-p6)/2, 2, asig*(1+p6)/2
          endin
</CsInstruments>
<CsScore>
f42  0  8193  11 1                ; for gbuzz
f46  0  2049  7 -1 1024 1 1024 -1 ; triangle

; ins  strt  dur  iterations  scale
i 100  0     0    5           .25

e 58 ; time for the last notes
</CsScore>
</CsoundSynthesizer>
