<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-fm-bass.csd: FM Bass with an Envelope
; Sam Marston. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gaOut     init      0

          instr     1

icps      =         cpsmidinn(p4)
iamp      =         p5/127

iA        =         1.505  ; controller 70, 0.01 to 3
iD        =         5.05   ; controller 71, 0.1 to 10
iS        =         0.55   ; controller 72, 0.1 to 1
iR        =         1.55   ; controller 73, 0.1 to 3
kFM       init      2.5    ; controller 74, 0 to 5

; iA = 0.01 ;seconds
; iD = 7 ;seconds
; iS = 0 ;level
; iR = 0.1 ;seconds

kndx      expsegr   .0001, iA, 10+(iamp*5), iD, 1+(iamp*5), iS, .01, iR, .01
irvbgain  =         0.3

aEnv      linsegr   0, iA, iamp, iD, iS, iR, 0
a1        foscil    aEnv/8, icps, 1, 2, kndx*kFM
          outs      a1*2.3, a1*2.3

gaOut     =         gaOut + a1 * irvbgain

          endin

          instr     2

irvbtime  =         0.7

aR, aL    reverbsc  gaOut, gaOut, irvbtime, 5000

          outs      aR*2.3, aL*2.3

gaOut     =         0

          endin
</CsInstruments>
<CsScore>
i 2 0 14
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
