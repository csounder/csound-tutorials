<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2702.csd: A 1/3-Octave Graphic Equalizer
; Erez Webman. From The Csound Book, CD-ROM chapter 27. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; SOUND-FILE READER, FOR ALL BANDS
gasig     diskin2   "guitar.wav", 1
          endin

          instr     2                 ; A SINGLE-BAND EQ MODULE
iq        =         4.318
ifrq      =         p4                ; CENTER FREQUENCY OF THIS BAND
iamp      =         ampdb(p5)         ; AMPLIFICATION OF THIS BAND
icmpamp   =         ampdb(-10)        ; GLOBAL AMPLIFICATION
asig      =         gasig
asig      butterbp  asig, ifrq, ifrq/iq
          outall    asig*iamp*icmpamp
          endin
</CsInstruments>
<CsScore>
; ins  strt  dur
i 1    0     5
i 1    5.2   5
; ins  strt  dur  freq   dB
i 2    0     5    32     0

; FLAT
; ins  strt  dur  freq   dB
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
i 2    0     5    20480  0
i 2    5.2   5    32     9

; MORE BASS AND TREBLE, LESS MIDDLE
; ins  strt  dur  freq   dB
i 2    5.2   5    40     9
i 2    5.2   5    50     9
i 2    5.2   5    63     9
i 2    5.2   5    80     9
i 2    5.2   5    101    9
i 2    5.2   5    127    9
i 2    5.2   5    160    0
i 2    5.2   5    201    0
i 2    5.2   5    253    0
i 2    5.2   5    320    -12
i 2    5.2   5    403    -12
i 2    5.2   5    508    -12
i 2    5.2   5    640    -12
i 2    5.2   5    806    -12
i 2    5.2   5    1016   -12
i 2    5.2   5    1280   -12
i 2    5.2   5    1613   -12
i 2    5.2   5    2032   -12
i 2    5.2   5    2560   0
i 2    5.2   5    3225   0
i 2    5.2   5    4064   0
i 2    5.2   5    5120   6
i 2    5.2   5    6451   6
i 2    5.2   5    8127   6
i 2    5.2   5    10240  6
i 2    5.2   5    12902  6
i 2    5.2   5    16255  6
i 2    5.2   5    20480  6
</CsScore>
</CsoundSynthesizer>
