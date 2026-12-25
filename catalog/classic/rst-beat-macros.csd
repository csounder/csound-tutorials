<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-beat-macros.csd: A Beat Written with Macros
; Brian Baughn. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; Real time parameter control of a continuous loop
; Brian Baughn
; Notes

; Beat Macro

; ENTER BPM HERE!

; ENTER BEATS PER MEASURE HERE!

gadelay   init      0
gadelay2  init      0

; The Loop
          instr     1
ktrigger  init      1
          if (ktrigger == 0) goto contin

          event     "i", 3, ((60 / 135 * 4) * (1 -1 )) + ((1 - 1) * 60 / 135), 60 / 135 * 4 ; turn on delay
; INSTR START  DUR   NOTE    LEVEL
          event     "i", 2, ((60 / 135 * 4) * (1 -1 )) + ((1 - 1) * 60 / 135), 60 / 135 / 4, 10.9133822323 * (2 ^ (5 + 1)), 1
          event     "i", 2, ((60 / 135 * 4) * (1 -1 )) + ((1.25 - 1) * 60 / 135), 60 / 135 / 4, 8.1757989156 * (2 ^ (4 + 1)), 1
          event     "i", 2, ((60 / 135 * 4) * (1 -1 )) + ((1.5 - 1) * 60 / 135), 60 / 135 / 4, 8.1757989156 * (2 ^ (5 + 1)), 1
          event     "i", 2, ((60 / 135 * 4) * (1 -1 )) + ((1.75 - 1) * 60 / 135), 60 / 135 / 4, 12.2498573744 * (2 ^ (4 + 1)), 1
          event     "i", 2, ((60 / 135 * 4) * (1 -1 )) + ((2 - 1) * 60 / 135), 60 / 135 / 4, 9.7227182413 * (2 ^ (5 + 1)), 1
          event     "i", 2, ((60 / 135 * 4) * (1 -1 )) + ((2.25 - 1) * 60 / 135), 60 / 135 / 4, 8.1757989156 * (2 ^ (4 + 1)), 1
          event     "i", 2, ((60 / 135 * 4) * (1 -1 )) + ((2.5 - 1) * 60 / 135), 60 / 135 / 4, 8.1757989156 * (2 ^ (5 + 1)), 1
          event     "i", 2, ((60 / 135 * 4) * (1 -1 )) + ((2.75 - 1) * 60 / 135), 60 / 135 / 4, 12.2498573744 * (2 ^ (4 + 1)), 1

          event     "i", 2, ((60 / 135 * 4) * (1 -1 )) + ((3 - 1) * 60 / 135), 60 / 135 / 4, 10.9133822323 * (2 ^ (5 + 1)), 1
          event     "i", 2, ((60 / 135 * 4) * (1 -1 )) + ((3.25 - 1) * 60 / 135), 60 / 135 / 4, 9.7227182413 * (2 ^ (5 + 1)), 1
          event     "i", 2, ((60 / 135 * 4) * (1 -1 )) + ((3.5 - 1) * 60 / 135), 60 / 135 / 4, 14.5676175474 * (2 ^ (3 + 1)), 1
          event     "i", 2, ((60 / 135 * 4) * (1 -1 )) + ((3.75 - 1) * 60 / 135), 60 / 135 / 4, 9.7227182413 * (2 ^ (5 + 1)), 1
          event     "i", 2, ((60 / 135 * 4) * (1 -1 )) + ((4 - 1) * 60 / 135), 60 / 135 / 4, 10.9133822323 * (2 ^ (4 + 1)), 1
          event     "i", 2, ((60 / 135 * 4) * (1 -1 )) + ((4.25 - 1) * 60 / 135), 60 / 135 / 4, 9.7227182413 * (2 ^ (5 + 1)), 1
          event     "i", 2, ((60 / 135 * 4) * (1 -1 )) + ((4.5 - 1) * 60 / 135), 60 / 135 / 4, 14.5676175474 * (2 ^ (3 + 1)), 1
          event     "i", 2, ((60 / 135 * 4) * (1 -1 )) + ((4.75 - 1) * 60 / 135), 60 / 135 / 4, 8.1757989156 * (2 ^ (5 + 1)), 1

; event "i", 2,
ktrigger  =         0
contin:
          endin

; The Synthesizer
          instr     2
kcutoff   init      2500                                        ; Cutoff, 200 to 8000
kres      init      20                                          ; Resonance, 1 to 80
kpan      init      .5                                          ; Pan, 0 to 1
a1        oscil     (.626 * p5), p4, 2
a2        oscil     (.626 * p5), p4 * 1.01, 2
a3        oscil     (.626 * p5), p4 * .99, 2
as        =         a1 + a2 + a3
afilt     rezzy     as, kcutoff, kres
kenv      linseg    0, .001, 1, .1, 0
aenv      =         afilt * kenv

afin      =         aenv
gadelay   =         afin * .9
aleft     =         (afin * (1- kpan))
aright    =         afin * (kpan)
          outs      aleft, aright
          endin

          instr     3                                           ; delay
asig      delay     gadelay, 60 / 135 / 2
asig2     delay     gadelay, 60 / 135
          outs      (asig + asig2) * .2, (asig + asig2) * .2
          endin
</CsInstruments>
<CsScore>
f 2 0 4096 7 -1 4096 1  ; sawtooth

; start the loop
i 1 0      .1
i 1 1.7778 .1
i 1 3.5556 .1
i 1 5.3333 .1
f 0 9
</CsScore>
</CsoundSynthesizer>
