<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; sumy-maskingvirtualpitch.csd: A Melody That Noise Cannot Hide
; Sumy. From The Csound Catalog: Psychoacoustics: Rossing. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; MASKING SPECTRAL AND VIRTUAL PITCH

; THIS DEMONSTRATION USES MASKING NOISE OF HIGH AND LOW FREQUENCY TO MASK OUT, ALTERNATELY, A
; MELODY CARRIED BY SINGLE PURE TONES OF LOW FREQUENCY AND THE SAME MELODY RESULTING FROM THE
; VIRTUAL PITCH FROM GROUPS OF THREE TONES OF HIGH FREQUENCY (4TH, 5TH AND 6TH HARMONICS). THE
; INABILITY OF THE LOW-FREQUENCY NOISE TO MASK THE VIRTUAL PITCH IN THE SAME RANGE POINTS OUT THE
; INADEQUENCY OF THE PLACE THEORY OF PITCH.
; YOU WILL HEAR THE FAMILIAR WESTMINISTER CHIME MELODY PLAYED WITH PAIRS OF TONES. THE FIRST TONE
; OF EACH PAIR IS A SINUSOID, THE SECOND A COMPLEX TONE OF THE SAME PITCH. THEN YOU WILL HEAR THE
; PURE TONE NOTES MASKED WITH A LOW-PASS NOISE. YOU WILL WILL STILL HEAR THE PITCHES OF THE COMPLEX
; TONES. LASTLY THE COMPLEX TONES IS MASKED BY HIGH-PASS NOISE. THE PURE TONE MELODY IS STILL HEARD.

; HEADER

          instr     1

iamp      =         ampdbfs(p4)
ifunc     =         p6

k1        linen     iamp, .02, p3, .02
a1        oscili    k1, p5, ifunc
          outall    a1
          endin

          instr     2

iamp      =         ampdbfs(p4)
ifc       =         p5             ; CENTER FREQUENCY

k1        linen     iamp, .02, p3, .02
anoise    randi     k1, .38 * ifc  ; NOISE WITH A BANDWIDTH FROM 182.9HZ - 407.1HZ
a1        oscil     anoise, ifc, 1
          outall    a1
          endin

          instr     3

iamp      =         ampdbfs(p4)
ifc       =         p5             ; CENTER FREQUENC

k1        linen     iamp, .02, p3, .02
anoise    randi     k1, .47 * ifc  ; NOISE WITH A BANDWIDTH FROM 731.87HZ - 2029.91HZ
a1        oscil     anoise, ifc, 1
          outall    a1
          endin
</CsInstruments>
<CsScore>
f 1 0 512 10 1  ; SINE WAVE
f 2 0 512 10 0 0 0 .5 .5 .5

; MASKING SPECTRAL AND VIRTUAL PITCH

t 0 67

;    p1      p2      p3    p4       p5       p6
; inst strt  isus amp   ifc    ifunc
i 1    1.00  .5   -16.4 261.63 1
i 1    1.55  .5   -16.4 261.63 2
i 1    2.10  .5   -16.4 329.63 1
i 1    2.65  .5   -16.4 329.63 2
i 1    3.20  .5   -16.4 293.66 1
i 1    3.75  .5   -16.4 293.66 2
i 1    4.30  .5   -16.4 196.00 1
i 1    4.85  .5   -16.4 196.00 2
i 1    6.00  .5   -16.4 261.63 1
i 1    6.55  .5   -16.4 261.63 2
i 1    7.10  .5   -16.4 293.66 1
i 1    7.65  .5   -16.4 293.66 2
i 1    8.20  .5   -16.4 329.63 1
i 1    8.75  .5   -16.4 329.63 2
i 1    9.30  .5   -16.4 261.63 1
i 1    9.85  .5   -16.4 261.63 2
i 1    11.00 .5   -16.4 329.63 1
i 1    11.55 .5   -16.4 329.63 2
i 1    12.10 .5   -16.4 293.66 1
i 1    12.65 .5   -16.4 293.66 2
i 1    13.20 .5   -16.4 261.63 1
i 1    13.75 .5   -16.4 261.63 2
i 1    14.30 .5   -16.4 196.00 1
i 1    14.85 .5   -16.4 196.00 2
i 1    16.00 .5   -16.4 261.63 1
i 1    16.55 .5   -16.4 261.63 2
i 1    17.10 .5   -16.4 293.66 1
i 1    17.65 .5   -16.4 293.66 2
i 1    18.20 .5   -16.4 329.63 1
i 1    18.75 .5   -16.4 329.63 2
i 1    19.30 .5   -16.4 261.63 1
i 1    19.85 .5   -16.4 261.63 2
s

; PURE TONES ARE MASKED

t 0 67

;    p1      p2      p3    p4       p5       p6
; inst strt  isus amp   ifc    ifunc
i 1    1.00  .5   -16.4 261.63 1
i 1    1.55  .5   -16.4 261.63 2
i 1    2.10  .5   -16.4 329.63 1
i 1    2.65  .5   -16.4 329.63 2
i 1    3.20  .5   -16.4 293.66 1
i 1    3.75  .5   -16.4 293.66 2
i 2    4.25  10.0 -3.9  295.00
i 1    4.30  .5   -16.4 196.00 1
i 1    4.85  .5   -16.4 196.00 2
i 1    6.00  .5   -16.4 261.63 1
i 1    6.55  .5   -16.4 261.63 2
i 1    7.10  .5   -16.4 293.66 1
i 1    7.65  .5   -16.4 293.66 2
i 1    8.20  .5   -16.4 329.63 1
i 1    8.75  .5   -16.4 329.63 2
i 1    9.30  .5   -16.4 261.63 1
i 1    9.85  .5   -16.4 261.63 2
i 1    11.00 .5   -16.4 329.63 1
i 1    11.55 .5   -16.4 329.63 2
i 1    12.10 .5   -16.4 293.66 1
i 1    12.65 .5   -16.4 293.66 2
i 1    13.20 .5   -16.4 261.63 1
i 1    13.75 .5   -16.4 261.63 2
i 1    14.30 .5   -16.4 196.00 1
i 1    14.85 .5   -16.4 196.00 2
i 1    16.00 .5   -16.4 261.63 1
i 1    16.55 .5   -16.4 261.63 2
i 1    17.10 .5   -16.4 293.66 1
i 1    17.65 .5   -16.4 293.66 2
i 1    18.20 .5   -16.4 329.63 1
i 1    18.75 .5   -16.4 329.63 2
i 1    19.30 .5   -16.4 261.63 1
i 1    19.85 .5   -16.4 261.63 2
s

; COMPLEX TONE IS MASKED

t 0 67

;    p1      p2      p3    p4       p5       p6
; inst strt  isus amp   ifc     ifunc
i 1    1.00  .5   -19.4 261.63  1
i 1    1.55  .5   -19.4 261.63  2
i 1    2.10  .5   -19.4 329.63  1
i 1    2.65  .5   -19.4 329.63  2
i 1    3.20  .5   -19.4 293.66  1
i 1    3.75  .5   -19.4 293.66  2
i 3    4.25  10.0 -2.4  1380.89
i 1    4.30  .5   -19.4 196.00  1
i 1    4.85  .5   -19.4 196.00  2
i 1    6.00  .5   -19.4 261.63  1
i 1    6.55  .5   -19.4 261.63  2
i 1    7.10  .5   -19.4 293.66  1
i 1    7.65  .5   -19.4 293.66  2
i 1    8.20  .5   -19.4 329.63  1
i 1    8.75  .5   -19.4 329.63  2
i 1    9.30  .5   -19.4 261.63  1
i 1    9.85  .5   -19.4 261.63  2
i 1    11.00 .5   -19.4 329.63  1
i 1    11.55 .5   -19.4 329.63  2
i 1    12.10 .5   -19.4 293.66  1
i 1    12.65 .5   -19.4 293.66  2
i 1    13.20 .5   -19.4 261.63  1
i 1    13.75 .5   -19.4 261.63  2
i 1    14.30 .5   -19.4 196.00  1
i 1    14.85 .5   -19.4 196.00  2
i 1    16.00 .5   -19.4 261.63  1
i 1    16.55 .5   -19.4 261.63  2
i 1    17.10 .5   -19.4 293.66  1
i 1    17.65 .5   -19.4 293.66  2
i 1    18.20 .5   -19.4 329.63  1
i 1    18.75 .5   -19.4 329.63  2
i 1    19.30 .5   -19.4 261.63  1
i 1    19.85 .5   -19.4 261.63  2
e
</CsScore>
</CsoundSynthesizer>
