<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syn-band-limited-ex-8.csd: Band Limits 8: With a Filter
; Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sawtooth wave
i_        ftgen     1, 0, 16384, 7, 1, 16384, -1

; GEN16
i_        ftgen     2, 0, 32768, -16, 1, 22050, 0, 22049

          instr     1

kphs      phasor    0.043
kfreq     table     kphs * 22050, 2, 0

kbw       linseg    22050, p3* .04, 1, p3 * .96, 1

a2        oscilikt  1000, kfreq, 1  ; gliss to sr/2

afilt     resonx    a2, kfreq, kbw, 4

asig      balance   afilt, a2

          outall    asig/4045
          endin
</CsInstruments>
<CsScore>
i 1 0 23
e
</CsScore>
</CsoundSynthesizer>
