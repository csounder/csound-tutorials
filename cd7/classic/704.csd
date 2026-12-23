<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 704.csd: A Phase Canon Written by a Grammar
; Michael Gogins. From The Csound Book, CD-ROM chapter 7. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE REWRITING RULES OF THE GRAMMAR
          strset    10, "note transpose 2 note transpose 14 note tempo 2 transpose 7 note transpose -6 note tempo .5 transpose -6 note transpose 3 note rest transpose -2 note transpose 12 transpose -3 note transpose -3 note transpose -3 note transpose -3 note note transpose -12 note rest note"
          strset    11, "cell0 cell0 cell1"
          strset    12, "cell0 rest cell0 rest cell2"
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
          event_i   "i", giins, gistart*iscale, gilen*iscale*1.5, 8+(gikey-60)/12, 75, gipan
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
          pen       "push instrument 1 cell1 pop instrument 2 cell2 ", p4, p5
          endin

          instr     1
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

          instr     2               ; NELSON MARIMBA
ifreq     =         cpsoct(p4)
iattack   =         .02
irelease  =         p3
p3        =         iattack+irelease
iamp      =         ampdb(p5-80)*2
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
</CsInstruments>
<CsScore>
f42  0  8193  11 1 ; for gbuzz

; ins  strt  dur  iterations  scale
i 100  0     0    12          1

e 48 ; time for the last notes
</CsScore>
</CsoundSynthesizer>
