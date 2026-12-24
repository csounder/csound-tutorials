<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// washington-ins2-modern.csd: Thirty-Three Layers of Rain
// Hoffman. From The Csound Catalog: University of Washington, students of Richard Karpen. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)
Tab4@global:i = ftgen(4, 0, 512, 7, 0, 50, .25, 50, .75, 350, .75, 62, 0)

freq:i = p4

instr 2
  a3:a = linseg:a(0, p3 * 0.3, 0.214, p3 * 0.5, 0.0183, p3 * 0.1, 0.00305, p3 * 0.1, 0)
  a33:a = expseg:a(15, p3 * 0.8, 25, p3 * 0.2, 30)
  a333:a = linseg:a(0, p3 * 0.5, 100, p3 * 0.5, 97)
  a1:a = fof(a3, a33, a333 + p4, 0, 40, 0.003, 0.02, 0.007, 25, 4, 2, p3, 0, 1)

  outs a1 * p5, a1 * p6

endin
</CsInstruments>
<CsScore>
i 2 0    10 20 .6 .4
i 2 .01  10 20 .5 .5
i 2 .02  10 20 .5 .5
i 2 .031 10 20 .5 .5
i 2 .042 10 20 .5 .5
i 2 .053 10 20 .5 .5
i 2 .064 10 20 .5 .5
i 2 .075 10 20 .4 .6
i 2 .086 10 20 .4 .6
i 2 .097 10 20 .4 .6
i 2 .18  10 20 .4 .6

i 2 0     10 20 0 1
i 2 1.01  10 22 0 1
i 2 1.02  10 25 0 1
i 2 1.031 10 29 0 1
i 2 1.042 10 34 0 1
i 2 1.053 10 40 0 1
i 2 1.064 10 47 0 1
i 2 1.075 10 56 0 1
i 2 1.086 10 56 0 1
i 2 1.097 10 56 0 1
i 2 1.18  10 56 0 1

i 2 0     10 100 1 0
i 2 1.91  10 100 1 0
i 2 1.92  10 100 1 0
i 2 1.931 10 100 1 0
i 2 1.942 10 100 1 0
i 2 1.953 10 100 1 0
i 2 1.964 10 100 1 0
i 2 1.975 10 100 1 0
i 2 1.986 10 100 1 0
i 2 1.997 10 100 1 0
i 2 2.18  10 100 1 0
</CsScore>
</CsoundSynthesizer>
