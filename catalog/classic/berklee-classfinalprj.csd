<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-classfinalprj.csd: Final Project: Three Parts of One Sound
; Peter Conrad. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; CLASSFINALPROJ.ORC (PETER CONRAD)

; THIS IS MY LARGE INSTRUMENT BROKEN DOWN INTO SEPERATE COMPONENTS
; TO ACCESS MORE CONTROL IN THE SCORE. I PLAN ON EXPANDING THIS
; INSTRUMENT AS WELL AS MY ORIGINAL LARGE ONE, AS I LEARN MORE
; ABOUT CSOUND.

          instr     1  ; Noise generator
ksweep    expseg    p8, p3/3, p9, p3/3, p10, p3/3, p11
k1        linen     p4, p5, p3, p6
a1        rand      k1
a2        reson     a1*.5, ksweep, p7
a3        reverb    (a1+a2), p12
          outall    a3*.1
          endin

          instr     2  ; FM OSCILLATOR
k1        linen     p4, p6, p3, p7
k2        linseg    0, p3*.2, 6, p3*.3, 5, p3*.3, 4, p3*.2, 1
a1        foscil    k1, p5, p9, p8, k2, 1
a2        reverb    a1, p10
          outall    a2*.2
          endin

          instr     3  ; PLUCK OSCILLATOR
k1        linen     p4, 0, p3, .75
a1        pluck     k1, p5, p6, 0, 3, 1
a2        comb      a1, p7, p8
          outall    a2*.75
          endin
</CsInstruments>
<CsScore>
; CLASS4.SCO

; This is a rough begining to a much larger piece. i plan on using
; A "FUGUE" IDEA WITH MY INSTRUMENTS.

f 1 0 4096 10 1  ; USE GEN10 TO COMPUTE A SINE WAVE

t 0 60 9 45 16 55

; foscl(p1) start(p2) dur(p3) amp(p4) freq(p5) attk(p6) rel(p7) mod(p8) car(p9) rvt(p10)
i 2 0  1.5 .16   493.9 .05 .8 .71 1 1.5
i 2 1  .   .     311.1 .05 .8 .81 1 .
i 2 2  .   .     466.2 .05 .8 .61 1 .
i 2 3  6.5 .107  440   .05 1  .51 1 6.5 12 9 7.5 2500 311.1 .1 1 .71 1 7.5
i 2 10 6.5 .0534 622.2 .1  1  .71 1 6.5
i 2 16 1.5 .16   493.9 .05 .8 .69 1 1.5
i 2 17 .   .     311.1 .05 .8 .79 1 .
i 2 18 .   .     466.2 .05 .8 .59 1 .
i 2 19 .   .     440   .05 1  .49 1 6.5
i 2 20 5.5 .107  440   .05 1  .39 1 5.5

; pluck(p1) start(p2) dur(p3) amp(p4) cps(p5) cps2(p6) rvt(p7) lpt(p8)
i 3         0         .5      .16     40      40       1       .06
i 3         1         .       .       .       .        .       .055
i 3         2         .       .       .       .        .       .05
i 3         3         1       .       .       .        2       .1
i 3         4         .5      .192    493.9   493.9    1       .1
i 3         4.51      .       .       311.1   311.1    .       .1
i 3         5.5       .       .       466.2   466.2    .       .1
i 3         6.01      .       .       440     440      .       .1
i 3         7         .       .       440     .        .       .1
i 3         7.05      .       .       311.1   311.1    .       .1
i 3         7.5       .       .       .       .        .       .1
i 3         7.55      .       .       440     440      .       .1
i 3         9.5       1       .       440     220      1       .05
i 3         9.55      1       .       466.2   466.2    1       .05
i 3         11        1       .       311.1   622.2    1       .05
i 3         11.05     1       .       329.6   329.6    1       .05
i 3         12.5      1       .       440     220      1       .05
i 3         12.55     1       .       415.3   415.3    1       .05
i 3         14        2       .       311.1   155.6    2       .1
i 3         14.05     2       .       293.7   293.7    2       .1
i 3         16        .5      .192    246.9   493.9    1       .1
i 3         16.5      .       .       155.6   311.1    .       .1
i 3         17.5      .       .       233.1   466.2    .       .1
i 3         18        .       .       220     440      .       .1
i 3         19        .       .       220     220      .       .1
i 3         19.5      .       .       311.1   311.1    .       .1
i 3         20.5      1       .       220     220      4.75    .15
i 3         20.525    1       .       311.1   311.1    4.75    .13
i 3         20.5      1       .       466.2   466.2    4.75    .11

; noise(p1) start(p2) dur(p3) amp(p4) attk(p5) rel(p6) bdwth(p7) frq1(p8) frq2(p9) frq3(p10) frq4(p11) rvt(p12)
i 1         0         2       .00641  .75      .8      35        100      6000     1000      7500
    2.5
i 1         1.75      7.50    .00534  .75      .8      50        7500     900      2500      150
    8
i 1         9         1.5     .00641  .05      .25     30        500      2500     1500      3500
    1.6
i 1         10.5      1.5     .00641  .05      .25     35        400      2400     1400      3400
    1.6
i 1         12        2       .00641  .05      .25     40        300      2300     1300      3300
    1.6
i 1         14        .33     .00641  0        .05     15        1000     2500     1000      2500
    .4
i 1         14.33     .       .00641  0        .05     20        .        .        .         .
    .4
i 1         14.66     .       .00641  0        .05     25        .        .        .         .
    .4
i 1         16        2       .00534  .75      .8      50        200      5000     900       7000
    2.5
i 1         17.75     3       .00534  .75      .8      35        300      6000     1000      7500
    3.5
i 1         20.75     4       .00534  .75      .8      20        400      7000     1500      8000
    4.5

e  ; INDICATES THE END OF THE SCORE
</CsScore>
</CsoundSynthesizer>
