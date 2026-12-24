<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; sumy-decibelscale.csd: The Decibel Scale
; Sumy. From The Csound Catalog: Psychoacoustics: Rossing. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE DECIBEL SCALE

; IN THIS DEMONSTRATION, WE HEAR BROADBAND NOISE REDUCED IN STEPS OF 6, 3, AND 1DB IN ORDER TO OB
; TAIN A FEELING FOR THE DECIBEL SCALE.
; BROADBAND NOISE IS REDUCED IN 10 STEPS OF 6 DECIBELS. THEN BROADBAND NOISE IS REDUCED IN 15 STEPS
; OF 3 DECIBELS. AND FINALLY, BROADBAND NOISE IS REDUCED IN STEPS OF 1 DECIBEL.
; HEADER

          instr     1

iamp      =         ampdb(p4)         ; P4 = AMPLITUDE IN DB

k1        linen     iamp, .01, p3, .01
anoise    randi     k1, .998 * 10010  ; BROADBAND NOISE 20 - 20KHZ
asig      oscil     anoise, anoise, 1
          outs      asig/11703, asig/11703
          endin
</CsInstruments>
<CsScore>
f 1 0 32768 10 1  ; SINE WAVE

; THE DECIBEL SCALE
; 6 DECIBEL DECRIMENTS
;    p1      p2      p3     p4
; inst strt dur amp
i 1    1.0  1.0 80
i 1    3.0  1.0 74
i 1    5.0  1.0 68
i 1    7.0  1.0 62
i 1    9.0  1.0 56
i 1    11.0 1.0 50
i 1    13.0 1.0 44
i 1    15.0 1.0 38
i 1    17.0 1.0 32
i 1    19.0 1.0 26
i 1    21.0 1.0 20
s
; 3 DECIBEL DECRIMNETS
;    p1      p2      p3     p4
; inst strt dur amp
i 1    1.0  1.0 80
i 1    3.0  1.0 77
i 1    5.0  1.0 74
i 1    7.0  1.0 71
i 1    9.0  1.0 68
i 1    11.0 1.0 65
i 1    13.0 1.0 62
i 1    15.0 1.0 58
i 1    17.0 1.0 55
i 1    19.0 1.0 52
i 1    21.0 1.0 49
i 1    23.0 1.0 46
i 1    25.0 1.0 43
i 1    27.0 1.0 40
i 1    29.0 1.0 37
i 1    31.0 1.0 34
s
; 1 DECIBEL DECRIMNETS
;    p1      p2      p3     p4
; inst strt dur amp
i 1    1.0  1.0 80
i 1    3.0  1.0 79
i 1    5.0  1.0 78
i 1    7.0  1.0 77
i 1    9.0  1.0 76
i 1    11.0 1.0 75
i 1    13.0 1.0 74
i 1    15.0 1.0 73
i 1    17.0 1.0 72
i 1    19.0 1.0 71
i 1    21.0 1.0 70
i 1    23.0 1.0 69
i 1    25.0 1.0 68
i 1    27.0 1.0 67
i 1    29.0 1.0 66
i 1    31.0 1.0 65
i 1    33.0 1.0 64
i 1    35.0 1.0 63
i 1    37.0 1.0 62
i 1    39.0 1.0 61
i 1    41.0 1.0 60
i 1    43.0 1.0 59
e
</CsScore>
</CsoundSynthesizer>
