<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-singh-mr-csound.csd: Mr. Csound
; Nikhil Singh. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sr    =   44100
; kr    =    4410
; ksmps  =     10

ga1       init      0                     ; global reverb variable intialization

; based on etude1.csd

          instr     101
ares      linen     0.5, 0.2, 0.2, 0.5
icps      =         cpsmidinn(p4)
a1        oscil     ares, icps, 1
          outall    a1*.73
ga1       =         ga1 + a1              ; adding a1 to global reverb
          endin

          instr     102
ares      linen     0.5, 0.2, 0.2, 0.5
icps      =         cpsmidinn(p4)
a1        foscil    ares, icps, 1, 2, 3, 1 ; simple 2 operator fm opcode
          outall    a1*.73
ga1       =         ga1 + a1              ; adding a1 to global reverb
          endin

          instr     103
ares      linen     0.5, 0.2, 0.2, 0.5
icps      =         cpsmidinn(p4)
a1        buzz      ares, icps, 10, 1     ; variable pulse train
          outall    a1*.73
ga1       =         ga1 + a1              ; adding a1 to global reverb
          endin

          instr     104
icps      =         cpsmidinn(p4)
a1        pluck     0.3, icps, 440, 2, 1  ; karplus-strong plucked string
afil      moogladder a1, 1900, 0.1
          outall    afil*.73
ga1       =         ga1 + afil            ; adding afil to global reverb
          endin

          instr     105
ares      linen     1, 0.1, 0.2, 4
icps      =         cpsmidinn(p4)
a1        loscil    ares, icps, 4, 440    ; sample-based looping oscillator
          outall    a1*.73
ga1       =         ga1 + a1              ; adding a1 to global reverb
          endin

; voice 2, for harmonies
          instr     106
ares      linen     0.5, 0.1, 0.2, 4
icps      =         cpsmidinn(p4)
a1        loscil    ares, icps, 4, 440    ; sample-based looping oscillator
afil      clfilt    a1, 400, 1, 4         ; high pass filter for harmonies
          outall    afil*.73
; ga1 = ga1 + a1 ;adding a1 to global reverb
          endin

; global reverb instrument
          instr     199
ares      clfilt    ga1, 700, 1, 4
arev, arev2 reverbsc  ares, ares, 0.7, 1000
          outs      arev*.73, arev2*.73

ga1       =         0
          endin
</CsInstruments>
<CsScore>
; Function 1 uses the GEN10 subroutine to compute a sine wave
; Function 2 uses the GEN10 subroutine to compute the first sixteen partials of a sawtooth wave
; Function 3 uses the GEN20 subroutine to compute a Hanning window for use as a grain envelope
; Function 4 uses the GEN01 subroutine to read in an AIF audio file

f 1 0 4096 10 1
f 2 0 4096 10 1 .5 .333 .25 .2 .166 .142 .125 .111 .1 .09 .083 .076 .071 .066 .062
f 3 0 4097 20 2 1
f 4 0 0 1 "sing.aif" 0 4 0

; inst start dur  note

; intro sequence 1   (sine)
i 101   0        0.3 69
i 101   +        0.3 73
i 101   +        0.3 76
i 101   +        0.3 80
i 101   +        0.3 78
i 101   +        0.3 76
i 101   +        0.3 73
i 101   +        0.3 69
i 101   +        0.3 71
i 101   +        0.3 74
i 101   +        0.3 78
i 101   +        0.3 81
i 101   +        0.6 80
i 101   +        0.6 68

; intro sequence 2   (saw)
i 102   4.8      0.3 57
i 102   +        0.3 61
i 102   +        0.3 64
i 102   +        0.3 68
i 102   +        0.3 66
i 102   +        0.3 64
i 102   +        0.3 61
i 102   +        0.3 57
i 102   +        0.3 59
i 102   +        0.3 62
i 102   +        0.3 66
i 102   +        0.3 69
i 102   +        0.6 71
i 102   +        0.6 56

; melody (voice)
i 105 9.0 0.3 76
i 105 +   0.3 78
i 105 +   0.6 80
i 105 +   1.8 78
i 105 +   0.3 80
i 105 +   0.3 80
i 105 +   0.3 78
i 105 +   2.1 80
i 105 +   0.3 81
i 105 +   0.3 81
i 105 +   0.3 80
i 105 +   0.6 81
i 105 +   0.6 80
i 105 +   0.3 74
i 105 +   0.3 74
i 105 +   0.3 73
i 105 +   2.1 74
i 105 +   0.3 80
i 105 +   0.3 80
i 105 +   0.3 78
i 105 +   0.6 80
i 105 +   0.6 78
i 105 +   0.3 73
i 105 +   0.3 73
i 105 +   0.3 71
i 105 +   0.9 73
i 105 +   0.3 81
i 105 +   0.3 83
i 105 +   0.6 85
i 105 +   0.6 85
i 105 +   0.3 85
i 105 +   0.3 81
i 105 +   0.6 83
i 105 +   1.2 81

;     harmony 1   (voice2)
i 106 9.6     0.6 73
i 106 +       1.8 73
i 106 +       0.3 72
i 106 +       0.3 72
i 106 +       0.3 72
i 106 +       2.1 72
i 106 +       0.3 73
i 106 +       0.3 73
i 106 +       0.3 71
i 106 +       0.6 73
i 106 +       0.6 71
i 106 +       0.3 70
i 106 +       0.3 70
i 106 +       0.3 70
i 106 +       2.1 70
i 106 +       0.3 75
i 106 +       0.3 75
i 106 +       0.3 75
i 106 +       0.6 75
i 106 +       0.6 75
i 106 +       0.3 68
i 106 +       0.3 68
i 106 +       0.3 68
i 106 +       0.9 68
i 106 +       0.3 74
i 106 +       0.3 77
i 106 +       0.6 81
i 106 +       0.6 81
i 106 +       0.3 81
i 106 +       0.3 78
i 106 +       0.6 80
i 106 +       1.2 76

;     harmony 2   (voice2)
i 106 9.6     0.6 69
i 106 +       1.8 69
i 106 +       0.3 66
i 106 +       0.3 66
i 106 +       0.3 63
i 106 +       2.1 66
i 106 +       0.3 69
i 106 +       0.3 69
i 106 +       0.3 68
i 106 +       0.6 69
i 106 +       0.6 65
i 106 +       0.3 66
i 106 +       0.3 66
i 106 +       0.3 66
i 106 +       2.1 66
i 106 +       0.3 71
i 106 +       0.3 71
i 106 +       0.3 71
i 106 +       0.6 71
i 106 +       0.6 71
i 106 +       0.3 64
i 106 +       0.3 64
i 106 +       0.3 64
i 106 +       0.9 64
i 106 +       0.3 71
i 106 +       0.3 74
i 106 +       0.6 76
i 106 +       0.6 76
i 106 +       0.3 78
i 106 +       0.3 71
i 106 +       0.6 76
i 106 +       1.2 73

;     verse arpeggios (pluck)
i 104 9.6   0.3       57
i 104 +     0.3       61
i 104 +     0.3       64
i 104 +     0.3       68
i 104 +     0.3       66
i 104 +     0.3       64
i 104 +     0.3       61
i 104 +     0.3       57
i 104 +     2.4       56

; reverb
i 199 0 30
</CsScore>
</CsoundSynthesizer>
