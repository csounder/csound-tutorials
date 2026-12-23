<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2709.csd: A Compressor for Every Band
; Erez Webman. From The Csound Book, CD-ROM chapter 27. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2                 ; SOUND-FILE READER, FOR ALL BANDS
gasig     diskin2   "speech.wav", 1
          endin

          instr     3                 ; ONE BAND OF THE COMPRESSOR
ifreq     =         p4                ; CENTER FREQUENCY
ithresh   =         p5                ; THRESHOLD, IN DB
iratio    =         1/p6              ; RATIO
ireamp    =         ampdb(p7)         ; COMPENSATION, IN DB
iq        =         2.85
icfreq    =         p8                ; SPEED OF THE ENVELOPE FOLLOWER
; FILTER
ain       =         gasig
ain       butterbp  ain, ifreq, ifreq/iq
ain       butterbp  ain, ifreq, ifreq/iq
ain       butterbp  ain, ifreq, ifreq/iq
ain       butterbp  ain, ifreq, ifreq/iq
; 3. ENVELOPE FOLLOWER
kenv      rms       ain, icfreq
kenv      =         dbamp(kenv+.000001)
; GAIN REDUCTION, IN DB
kreduce   =         (kenv >= ithresh ? (kenv-ithresh)*(iratio-1) : 0)
areduce   interp    kreduce
areduce   butterlp  areduce, icfreq
          outall    ain*ampdb(areduce)*ireamp*.3
          endin
</CsInstruments>
<CsScore>
; ins  strt  dur
i 2    0     6
i 2    6.2   6
; ins  strt  dur  freq   thresh  ratio  comp  speed
i 3    0     6    32     0       1      0     20
i 3    0     6    40     0       1      0     20
i 3    0     6    50     0       1      0     20
i 3    0     6    63     0       1      0     20
i 3    0     6    80     0       1      0     20
i 3    0     6    101    0       1      0     20
i 3    0     6    127    0       1      0     20
i 3    0     6    160    0       1      0     20
i 3    0     6    201    0       1      0     20
i 3    0     6    253    0       1      0     20
i 3    0     6    320    0       1      0     20
i 3    0     6    403    0       1      0     20
i 3    0     6    508    0       1      0     20
i 3    0     6    640    0       1      0     20
i 3    0     6    806    0       1      0     20
i 3    0     6    1016   0       1      0     20
i 3    0     6    1280   0       1      0     20
i 3    0     6    1613   0       1      0     20
i 3    0     6    2032   0       1      0     20
i 3    0     6    2560   0       1      0     20
i 3    0     6    3225   0       1      0     20
i 3    0     6    4064   0       1      0     20
i 3    0     6    5120   0       1      0     20
i 3    0     6    6451   0       1      0     20
i 3    0     6    8127   0       1      0     20
i 3    0     6    10240  0       1      0     20
i 3    0     6    12902  0       1      0     20
i 3    0     6    16255  0       1      0     20
i 3    0     6    18000  0       1      0     20
i 3    6.2   6    32     0       1      0     20
i 3    6.2   6    40     0       1      0     20
i 3    6.2   6    50     0       1      0     20
i 3    6.2   6    63     0       1      0     20
i 3    6.2   6    80     0       1      0     20
i 3    6.2   6    101    0       1      0     20
i 3    6.2   6    127    0       1      0     20
i 3    6.2   6    160    0       1      0     20
i 3    6.2   6    201    0       1      0     20
i 3    6.2   6    253    0       1      0     20
i 3    6.2   6    320    0       1      0     20
i 3    6.2   6    403    0       1      0     20
i 3    6.2   6    508    -30     2.5    9     40
i 3    6.2   6    640    -30     2.7    11    40
i 3    6.2   6    806    -30     2.9    13    40
i 3    6.2   6    1016   -35     3.1    15    40
i 3    6.2   6    1280   -35     3.4    15    40
i 3    6.2   6    1613   -35     3.4    15    40
i 3    6.2   6    2032   -40     3.4    15    40
i 3    6.2   6    2560   -40     3.2    15    40
i 3    6.2   6    3225   -45     3      12    40
i 3    6.2   6    4064   -45     2      12    40
i 3    6.2   6    5120   -45     1      12    20
i 3    6.2   6    6451   -45     1      12    20
i 3    6.2   6    8127   -45     1      12    20
i 3    6.2   6    10240  -45     1      12    20
i 3    6.2   6    12902  -45     1      12    20
i 3    6.2   6    16255  -45     1      12    20
i 3    6.2   6    18000  -45     1      12    20
</CsScore>
</CsoundSynthesizer>
