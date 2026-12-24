<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-ampmod.csd: Amplitude Modulation, 0 to 200 Percent
; Joe Ciarcia. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; AMPLITUDE MODULATION
; FLOW CHART ON PAGE 81 OF "COMPUTER MUSIC"
; FIGURE 3.13 EXAMPLE A

          instr     1

; 100% MODULATION

iamp      =         p4

amod      oscili    1 * iamp, 440, 1
acar      oscili    amod + iamp, 440, 1
          outall    acar
          endin

          instr     2

; 0% TO 100% MODULATION OVER 4 SECONDS
; USING A LINEAR SIGNAL GENERATOR

iamp      =         p4

kenv      line      0, p3, 1
amod      oscili    kenv * iamp, 440, 1
acar      oscili    amod + iamp, 440, 1
          outall    acar
          endin

          instr     3

; 0% TO 200% MODULATION OVER 4 SECONDS
; USING A LINEAR SIGNAL GENERATOR

iamp      =         p4

kenv      line      0, p3, 2
amod      oscili    kenv * iamp, 440, 1
acar      oscili    amod + iamp, 440, 1
          outall    acar
          endin
</CsInstruments>
<CsScore>
; AMPLITUDE MODULATION
; Flow chart on page 81 of "computer music"
; FIGURE 3.13 EXAMPLE A

f 1 0 8192 10 1

i 1 0   4 .305
i 2 4.5 4 .305
i 3 9   4 .305
e
</CsScore>
</CsoundSynthesizer>
