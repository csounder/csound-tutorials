<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; Thirteen images: 4 3 2 1 2 3 4 3 2 1 2 3 4 players. It is the same backwards.
; The plan is the one of Black Angels by George Crumb (1970). The notes and the sounds are our own.
; Dr.B's Csound Instrument Library
sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1
gaL init 0
gaR init 0
instr 1
 icps  = cpsmidinn(p4)
 ik    = p7                          ; 0 = the edge of the piece, 6 = its middle
 aenv  linsegr 0, .05+ik*.03, 1, p3-1, .55, .9, 0
 ktr   lfo   .45*(ik % 3 == 0 ? 1 : .15), 11+p4*.07
 kvib  lfo   .004, 4.6+p6
 ; a bow close to the bridge (image 1), a glass (image 4), or something between them
 iglass = (ik == 3 ? 1 : ik == 1 || ik == 5 ? .5 : 0)
 astr  vco2  1, icps*(1+kvib)
 astr  butterbp astr, icps*(3.1+.6*ktr), icps*2.4
 agl   poscil 1, icps*2*(1+kvib*.4)
 ag2   poscil .28, icps*5.43
 asig  = (astr*1.5*(1-iglass)+(agl+ag2)*.55*iglass)*(1-.5+ktr)*aenv*p5
 aL, aR pan2 asig, p6
 gaL += aL
 gaR += aR
endin
instr 99
 aL, aR reverbsc gaL, gaR, .88, 6500
 aL dcblock2 gaL*.7+aL*.45
 aR dcblock2 gaR*.7+aR*.45
 outs aL*1.35, aR*1.35
 gaL = 0
 gaR = 0
endin
</CsInstruments>
<CsScore>
i 1 0.00 4.10 50 0.170 0.23 0
i 1 0.05 4.10 56 0.170 0.41 0
i 1 0.10 4.10 63 0.170 0.59 0
i 1 0.15 4.10 69 0.170 0.77 0
i 1 3.20 4.10 52 0.231 0.26 1
i 1 3.25 4.10 58 0.231 0.50 1
i 1 3.30 4.10 65 0.231 0.74 1
i 1 6.40 4.10 55 0.283 0.32 2
i 1 6.45 4.10 61 0.283 0.68 2
i 1 9.60 4.10 62 0.500 0.50 3
i 1 12.80 4.10 57 0.283 0.32 4
i 1 12.85 4.10 63 0.283 0.68 4
i 1 16.00 4.10 53 0.231 0.26 5
i 1 16.05 4.10 59 0.231 0.50 5
i 1 16.10 4.10 66 0.231 0.74 5
i 1 19.20 4.10 50 0.170 0.23 6
i 1 19.25 4.10 56 0.170 0.41 6
i 1 19.30 4.10 63 0.170 0.59 6
i 1 19.35 4.10 69 0.170 0.77 6
i 1 22.40 4.10 53 0.231 0.26 5
i 1 22.45 4.10 59 0.231 0.50 5
i 1 22.50 4.10 66 0.231 0.74 5
i 1 25.60 4.10 57 0.283 0.32 4
i 1 25.65 4.10 63 0.283 0.68 4
i 1 28.80 4.10 62 0.500 0.50 3
i 1 32.00 4.10 55 0.283 0.32 2
i 1 32.05 4.10 61 0.283 0.68 2
i 1 35.20 4.10 52 0.231 0.26 1
i 1 35.25 4.10 58 0.231 0.50 1
i 1 35.30 4.10 65 0.231 0.74 1
i 1 38.40 4.10 50 0.170 0.23 0
i 1 38.45 4.10 56 0.170 0.41 0
i 1 38.50 4.10 63 0.170 0.59 0
i 1 38.55 4.10 69 0.170 0.77 0
i 99 0 45.6
e
</CsScore>
</CsoundSynthesizer>
