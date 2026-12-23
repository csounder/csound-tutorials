<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2703.csd: A Narrow 1/3-Octave Graphic Equalizer
; Erez Webman. From The Csound Book, CD-ROM chapter 27. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; SOUND-FILE READER, FOR ALL BANDS
gasig     diskin2   "guitar.wav", 1
          endin

          instr     2                 ; A SINGLE-BAND EQ MODULE
iq        =         2.85
ifrq      =         p4                ; CENTER FREQUENCY OF THIS BAND
iamp      =         ampdb(p5)         ; AMPLIFICATION OF THIS BAND
icmpamp   =         ampdb(-10)        ; GLOBAL AMPLIFICATION
asig      =         gasig
asig      butterbp  asig, ifrq, ifrq/iq
asig      butterbp  asig, ifrq, ifrq/iq
asig      butterbp  asig, ifrq, ifrq/iq
asig      butterbp  asig, ifrq, ifrq/iq
          outall    asig*iamp*icmpamp
          endin
</CsInstruments>
<CsScore>
; ins  strt  dur
i 1    0     5
i 1    5.2   5
i 1    10.4  5
; ins  strt  dur  freq   dB
i 2    0     5    32     0
i 2    0     5    40     0
i 2    0     5    50     0
i 2    0     5    63     0
i 2    0     5    80     0
i 2    0     5    101    0
i 2    0     5    127    0
i 2    0     5    160    0
i 2    0     5    201    0
i 2    0     5    253    0
i 2    0     5    320    0
i 2    0     5    403    0
i 2    0     5    508    0
i 2    0     5    640    0
i 2    0     5    806    0
i 2    0     5    1016   0
i 2    0     5    1280   0
i 2    0     5    1613   0
i 2    0     5    2032   0
i 2    0     5    2560   0
i 2    0     5    3225   0
i 2    0     5    4064   0
i 2    0     5    5120   0
i 2    0     5    6451   0
i 2    0     5    8127   0
i 2    0     5    10240  0
i 2    0     5    12902  0
i 2    0     5    16255  0
i 2    0     5    18000  0
i 2    5.2   5    32     0
i 2    5.2   5    40     0
i 2    5.2   5    50     0
i 2    5.2   5    63     0
i 2    5.2   5    80     0
i 2    5.2   5    101    0
i 2    5.2   5    127    0
i 2    5.2   5    160    0
i 2    5.2   5    201    0
i 2    5.2   5    253    0
i 2    5.2   5    320    0
i 2    5.2   5    403    0
i 2    5.2   5    508    -90
i 2    5.2   5    640    -90
i 2    5.2   5    806    -90
i 2    5.2   5    1016   -90
i 2    5.2   5    1280   -90
i 2    5.2   5    1613   -90
i 2    5.2   5    2032   -90
i 2    5.2   5    2560   -90
i 2    5.2   5    3225   -90
i 2    5.2   5    4064   -90
i 2    5.2   5    5120   0
i 2    5.2   5    6451   0
i 2    5.2   5    8127   0
i 2    5.2   5    10240  0
i 2    5.2   5    12902  0
i 2    5.2   5    16255  0
i 2    5.2   5    18000  0
i 2    10.4  5    32     -90
i 2    10.4  5    40     -90
i 2    10.4  5    50     -90
i 2    10.4  5    63     -90
i 2    10.4  5    80     -90
i 2    10.4  5    101    -90
i 2    10.4  5    127    -90
i 2    10.4  5    160    -90
i 2    10.4  5    201    -90
i 2    10.4  5    253    -90
i 2    10.4  5    320    -90
i 2    10.4  5    403    -90
i 2    10.4  5    508    9
i 2    10.4  5    640    9
i 2    10.4  5    806    9
i 2    10.4  5    1016   9
i 2    10.4  5    1280   9
i 2    10.4  5    1613   9
i 2    10.4  5    2032   9
i 2    10.4  5    2560   9
i 2    10.4  5    3225   9
i 2    10.4  5    4064   9
i 2    10.4  5    5120   -90
i 2    10.4  5    6451   -90
i 2    10.4  5    8127   -90
i 2    10.4  5    10240  -90
i 2    10.4  5    12902  -90
i 2    10.4  5    16255  -90
i 2    10.4  5    18000  -90
</CsScore>
</CsoundSynthesizer>
