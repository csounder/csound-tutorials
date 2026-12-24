<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-beat-stutter.csd: Cutting Up a Beat
; Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     101

iskip     =         p4
a1, a2    diskin2   "sa_beat1.aif", 1, iskip
kenv      expseg    .001, .001, 1, p3 - .002, 1, .001, .001

a1        =         a1 * kenv
a2        =         a2 * kenv
a1        =         a1 * p5
a2        =         a2 * p5
          outs      a1*.48, a2*.48
          endin

          instr     102

iskip     =         p4
kpitch    linseg    1, 1, 1, .817, 0
a1, a2    diskin2   "sa_beat1.aif", kpitch, iskip
kenv      expseg    .001, .001, 1, 1.4, 1, .417, .001

a1        =         a1 * kenv
a2        =         a2 * kenv
a1        =         a1 * p5
a2        =         a2 * p5
          outs      a1*.48, a2*.48
          endin

          instr     103

iskip     =         p4
kpitch    linseg    1, 1, 1
a1, a2    diskin2   "sa_beat1.aif", kpitch, iskip
kenv      expseg    .001, .001, 1, p3 - .002, 1, .001, .001

a1        =         a1 * kenv
a2        =         a2 * kenv
a1        =         a1 * p5
a2        =         a2 * p5
          outs      a1*.48, a2*.48
          endin

          instr     104

iskip     =         p4
kpitch    linseg    -1, 1, -1
a1, a2    diskin2   "sa_beat1.aif", kpitch, iskip
kenv      expseg    .001, .001, 1, p3 - .002, 1, .001, .001

a1        =         a1 * kenv
a2        =         a2 * kenv
a1        =         a1 * p5
a2        =         a2 * p5
          outs      a1*.48, a2*.48
          endin
</CsInstruments>
<CsScore>
; Beat Macro

; ENTER BPM HERE!

; ENTER BEATS PER MEASURE HERE!

; Start

; INSTR START DUR      SKIP AMP
i 101   0     1.819009 0    1
i 101   +     1.819009 .    .

; Stutter
i 101 3.183265 0.056844 0.454752 .5
i 101 +        .        .        .
i 101 +        .        .        .
i 101 +        .        .        .
i 101 +        0.028422 .        .
i 101 +        .        .        .
i 101 +        .        .        .
i 101 +        .        .        .
i 101 +        .        .        .
i 101 +        .        .        .
i 101 +        .        .        .
i 101 +        .        .        .

i 101 3.638017 1.819009 0 1
i 101 +        1.364256 . .

i 103 6.821282 0.113688 0        .5
i 104 6.93497  0.113688 0.113688 .5
i 103 7.048658 0.113688 0        .5
i 104 7.162347 0.113688 0.113688 .5

;     Start    Changing the      beat
i 101 7.276035 0.227376 0        1
i 101 +        0.227376 0        .
i 101 +        0.113688 0.454752 .
i 101 +        .        .        .5
i 101 +        1.13688  0.682128 1

i 101 9.095043 1.819009 0 .

i 101 10.914052 0.227376 0        1
i 101 11.02774  0.227376 0.454752 .5
i 101 11.368804 0.454752 0.454752 1
i 101 11.709868 0.227376 1.364256 .5
i 101 11.937244 0.227376 1.364256 .5
i 101 12.050932 0.454752 0        1

; stutter
i 101 12.278308 0.056844 1.364256 .5
i 101 +         .        .        .
i 101 +         .        .        .
i 101 +         .        .        .
i 101 +         0.227376 .        1

i 101 12.73306  0.454752 0        1
i 101 13.187813 0.227376 0        .
i 101 13.415189 0.227376 0.454752 .
i 101 13.642565 0.909504 0.909504 .

; stutter
i 101 14.097317 0.028422 0.454752 .3
i 101 +         .        .        .
i 101 +         .        .        .
i 101 +         .        .        .
i 101 +         0.028422 0.454752 .3
i 101 +         .        .        .
i 101 +         .        .        .
i 101 +         .        .        .
i 101 +         0.014211 .        .
i 101 +         .        .        .
i 101 +         .        .        .
i 101 +         .        .        .
i 101 +         .        .        .
i 101 +         .        .        .
i 101 +         .        .        .
i 101 +         .        .        .
i 101 +         0.007106 0        .1
i 101 +         .        .        .
i 101 +         .        .        .
i 101 +         .        .        .
i 101 +         .        .        .
i 101 +         .        .        .
i 101 +         .        .        .
i 101 +         .        .        .
i 101 +         0.003553 .        .
i 101 +         .        .        .
i 101 +         .        .        .
i 101 +         .        .        .
i 101 +         .        .        .
i 101 +         .        .        .
i 101 +         .        .        .
i 101 +         .        .        .
i 101 +         .        .        .
i 101 +         .        .        .
i 101 +         .        .        .
i 101 +         .        .        .
i 101 +         .        .        .
i 101 +         .        .        .
i 101 +         .        .        .
i 101 +         .        .        .

i 101 14.552069 1.819009 0 1
i 101 16.371078 1.819009 0 1
i 101 0         10
</CsScore>
</CsoundSynthesizer>
