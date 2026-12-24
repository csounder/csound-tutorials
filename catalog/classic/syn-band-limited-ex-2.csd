<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syn-band-limited-ex-2.csd: Band Limits 2: A Sawtooth Folds Back
; Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sawtooth wave
i_        ftgen     30000, 0, 16384, 7, 1, 16384, -1

; GEN16
i_        ftgen     30500, 0, 32768, -16, 1, 22050, 0, 22049

          instr     1

; PHASOR AND TABLE READER
kphs      phasor    0.043
kfreq     table     kphs * 22050, 30500, 0
; printk2 kfreq, 5

a2        oscilikt  1000, kfreq, 30000
          outall    a2/1170
          endin
</CsInstruments>
<CsScore>
i 1 0 23

e
</CsScore>
</CsoundSynthesizer>
