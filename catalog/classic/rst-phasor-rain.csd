<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-phasor-rain.csd: rst-phasor-rain
; From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Rain on Phasor Filters
; made for this library by Dr.B & Dr.C, December 2026
; with the phasor filters of Max Mathews and Julius O. Smith III (2003), in Csound: mvmfilter

          seed      0
giOut[]   init      2

          instr     1
icps      =         p4   ; Pitch
iamp      =         p5   ; Loudness
kdens     init      9    ; Drops per second, .3 to 60
kdec      init      2.5  ; Ringing time in seconds, .05 to 12
khigh     init      12   ; Highest harmonic, 1 to 32
kscat     init      0    ; Out of tune, 0 to 1
kenv      linsegr   0, .05, 1, .2, 0
ktrig     dust      1, kdens
          if ktrig > 0 then
kh        =         int(random:k(1, khigh + .999))
kh        *=        1 + rnd31:k(.06 * kscat, 0)
          event     "i", 2, 0, kdec, icps * kh, iamp * kenv * abs(ktrig) / sqrt(kh), kdec, random:k(.05, .95)
          endif
          endin

          instr     2    ; one drop, one filter
ahit      mpulse    p5, 0
ahit      butterlp  ahit * 8, 6000
aout      mvmfilter ahit, p4 < 16000 ? p4 : 16000, p6 / 6.91
aout      *=        linseg:a(1, p3 - .02, 1, .02, 0)
aL, aR    pan2      aout * .07, p7
          outs      aL, aR
          endin
</CsInstruments>
<CsScore>
i 1 0 14 110    .8
i 1 6 8  164.81 .6
i 1 9 5  73.42  .9
e
</CsScore>
</CsoundSynthesizer>
