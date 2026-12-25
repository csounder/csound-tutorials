<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rcb-retrigger-modern.csd: Restart a Note at Random
// Unknown author. From The Csound Catalog: Processing Studies. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8, -2, 6.11, 7.02, 7.09, 7.11, 8.06, 8.11, 9.02, 9.09)
Tab2@global:i = ftgen(2, 0, 8, -2, 7.00, 7.02, 7.09, 7.11, 8.04, 8.00, 8.09, 8.11)
Tab3@global:i = ftgen(3, 0, 8, -2, 6.11, 7.02, 7.07, 8.06, 8.04, 8.11, 7.02, 7.07)
Tab4@global:i = ftgen(4, 0, 8, -2, 6.09, 7.02, 7.07, 8.06, 8.04, 8.09, 7.02, 7.07)
Tab5@global:i = ftgen(5, 0, 8, -2, 6.07, 7.02, 7.07, 8.06, 8.04, 8.07, 7.02, 7.07)
Tab6@global:i = ftgen(6, 0, 8, -2, 6.11, 7.02, 7.09, 8.02, 8.06, 8.11, 9.02, 9.09)
Tab7@global:i = ftgen(7, 0, 8, -2, 6.06, 7.02, 7.09, 8.02, 8.06, 9.06, 9.02, 9.09)
Tab8@global:i = ftgen(8, 0, 8, -2, 6.07, 7.02, 7.07, 8.02, 8.07, 9.07, 9.02, 9.07)
Tab9@global:i = ftgen(9, 0, 8, -2, 7.04, 7.07, 8.06, 8.04, 9.04, 9.07, 10.06, 10.07)
Tab10@global:i = ftgen(10, 0, 8, -2, 7.11, 7.07, 8.06, 7.11, 8.11, 9.07, 10.06, 10.07)
Tab11@global:i = ftgen(11, 0, 8, -2, 7.10, 7.07, 8.06, 7.10, 9.04, 9.07, 10.06, 10.07)
Tab12@global:i = ftgen(12, 0, 8, -2, 7.09, 7.07, 8.06, 7.09, 9.04, 9.07, 10.06, 10.07)
Tab30@global:i = ftgen(30, 0, 4096, 10, 1)

gcmb@global:a init 0
grvb@global:a init 0

instr 1

  dur:i = p3
  amp:i = p4
  chrd:i = p5
  ipan:i = p6

  krnd:k = rand:k(4)
  rndg:k = rand:k(0.1)
  dcyl:k = line:k(1, dur, 0)
  dcyr:k = oscil:k(0.5, 6, 30)
  dcy:k = dcyr + 0.5
  kpan:k = line:k(ipan, dur, 0.5)

start:
  irnd:i = 4 + i(krnd)
  rndi:i = int(irnd)
  gap:i = 0.12 + i(rndg)
  ibw:i = 1000 * i(rndg)
  timout 0, gap, contin
  reinit start

contin:

  freq:i = table:i(rndi, chrd)
  cps:i = cpspch(freq)

  env1:k = expseg:k(0.001, 0.005, 1, gap - 0.01, 1, 0.005, 0.001)
  env2:k = expseg:k(0.001, 0.005, 1, gap * 0.5 - 0.01, 1, 0.005, 0.001)
  kbw:k = line:k(0, gap, 2 * ibw)

  a1:a = diskin:a("perotin.aif", 1.01)
  a2:a = diskin:a("perotin.aif", 0.98, 0.1)

  a1 = a1 * env1
  a2 = a2 * env2

  flt:a = butterbr(a1 + a2, cps, kbw)

  outs (flt * dcy * dcyl * kpan) * 2.5, (flt * dcy * dcyl * (1 - kpan)) * 2.5
endin

// same thing, but with inverted random number

instr 2

  dur:i = p3
  amp:i = p4
  chrd:i = p5
  ipan:i = p6

  krnd:k = rand:k(4)
  rndg:k = rand:k(0.1)
  dcyl:k = line:k(1, dur, 0)
  dcyr:k = oscil:k(0.5, 12, 30)
  dcy:k = dcyr + 0.5
  kpan:k = line:k(ipan, dur, 0.5)

start:
  irnd:i = 4 - i(krnd)
  rndi:i = int(irnd)
  gap:i = 0.15 - i(rndg)
  ibw:i = 1000 * i(rndg)
  timout 0, gap, contin
  reinit start

contin:

  freq:i = table:i(rndi, chrd)
  cps:i = cpspch(freq)

  env1:k = expseg:k(0.001, 0.005, 1, gap - 0.01, 1, 0.005, 0.001)
  env2:k = expseg:k(0.001, 0.005, 1, gap * 0.5 - 0.01, 1, 0.005, 0.001)
  kbw:k = line:k(ibw, gap, 0)

  a1:a = diskin:a("perotin.aif", 1.01)
  a2:a = diskin:a("perotin.aif", 0.98, 0.1)

  a1 = a1 * env1
  a2 = a2 * env2

  flt:a = butterbr(a1 + a2, cps, kbw)

  outs (flt * dcy * dcyl * kpan) * 2.5, (flt * dcy * dcyl * (1 - kpan)) * 2.5
endin
</CsInstruments>
<CsScore>
t 0 120
s
t 0 120

//instr start dur amp   chrd pan
i 1     0     3   10000 1    0
i .     +     5   .     2    .
i .     +     3   .     1    .
i .     +     5   .     2    .
i .     +     3   .     1    .
i .     +     5   .     2    .
i .     +     3   .     1    .
i .     +     1.5 .     6    .
i .     +     1.5 .     7    .
i .     +     2   .     8    .
i .     +     4   .     3    .
i .     +     .   .     .    .
i .     +     .   .     4    .
i .     +     .   .     .    .
i .     +     .   .     5    .
i .     +     .   .     .    .
i .     +     .   .     .    .
i .     +     .   .     .    .
i .     +     3   .     1    .
i .     +     5   .     2    .
i .     +     3   .     1    .
i .     +     5   .     2    .

//  same thing off   1 beat
i 1 1    3     10000 1 .3
i . +    5     .     2 .
i . +    3     .     1 .
i . +    5     .     2 .
i . +    3     .     1 .
i . +    5     .     2 .
i . +    3     .     1 .
i . +    1.5   .     6 .
i . +    1.5   .     7 .
i . +    2     .     8 .
i . +    4     .     3 .
i . +    .     .     . .
i . +    .     .     4 .
i . +    .     .     . .
i . +    .     .     5 .
i . +    .     .     . .
i . +    .     .     . .
i . +    .     .     . .
i . +    3     .     1 .
i . +    5     .     2 .
i . +    3     .     1 .
i . +    5     .     2 .

// other stereo side,

i 2 0 3   10000 1 1
i . + 5   .     2 .
i . + 3   .     1 .
i . + 5   .     2 .
i . + 3   .     1 .
i . + 5   .     2 .
i . + 3   .     1 .
i . + 1.5 .     6 .
i . + 1.5 .     7 .
i . + 2   .     8 .
i . + 4   .     3 .
i . + .   .     . .
i . + .   .     4 .
i . + .   .     . .
i . + .   .     5 .
i . + .   .     . .
i . + .   .     . .
i . + .   .     . .
i . + 3   .     1 .
i . + 5   .     2 .
i . + 3   .     1 .
i . + 5   .     2 .

// delayed 1

i 2 1 3   10000 1 .7
i . + 5   .     2 .
i . + 3   .     1 .
i . + 5   .     2 .
i . + 3   .     1 .
i . + 5   .     2 .
i . + 3   .     1 .
i . + 1.5 .     6 .
i . + 1.5 .     7 .
i . + 2   .     8 .
i . + 4   .     3 .
i . + .   .     . .
i . + .   .     4 .
i . + .   .     . .
i . + .   .     5 .
i . + .   .     . .
i . + .   .     . .
i . + .   .     . .
i . + 3   .     1 .
i . + 5   .     2 .
i . + 3   .     1 .
i . + 5   .     2 .
</CsScore>
</CsoundSynthesizer>
