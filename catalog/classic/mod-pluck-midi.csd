<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-pluck-midi.csd: A Pluck That Is Brighter When You Hit It
; Sam Marston. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gaOut     init      0

          instr     1

icps      =         cpsmidinn(p4)
iamp      =         p5/127
iAttack   =         0.01  ; seconds
iRelease  =         0.1   ; seconds
; kndx line 0, 10, 20
irvbgain  =         0.1

kEnv      linsegr   0, iAttack, iamp, 10, 0, iRelease, 0
a1        pluck     kEnv, icps, icps/iamp, 0, 6
          outs      a1, a1

gaOut     =         gaOut + a1 * irvbgain

          endin

          instr     2

irvbtime  =         0.9

aR, aL    reverbsc  gaOut, gaOut, irvbtime, 5000

          outs      aR, aL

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
