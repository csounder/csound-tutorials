<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syn-band-limited-ex-4.csd: Band Limits 4: One Table for Every Key
; Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Create a rich sawtooth wave
i_        ftgen     30000, 0, 16384, 7, 1, 16384, -1

; generate bandlimited sawtooth waves for MIDI pitch nums
i0        =         0
loop1:
imaxh     =         sr / (2 * 440.0 * exp (log(2.0) * (i0 - 69) / 12))
i_        ftgen     i0, 0, 4096, -30, 30000, 1, imaxh
i0        =         i0 + 1
          if (i0 < 127.5) igoto loop1

; GEN16 ;create a straight line function of numbers from 1 to 128
i_        ftgen     30500, 0, 128, -16, 1, 127, 0, 128

          instr     1

; pulse thru the table once in time of p3
kphs      phasor    0.043
ktable    table     kphs * 128, 30500, 0

; convert midi pitch nums to hertz
kcps      =         440.0 * exp (log(2.0) * (ktable - 69) / 12)

; add portamento for freqs
kfrq      port      kcps, 0.09
a2        oscilikt  2000, kfrq, ktable

          outall    a2/2731
          endin
</CsInstruments>
<CsScore>
i 1 0 23
</CsScore>
</CsoundSynthesizer>
