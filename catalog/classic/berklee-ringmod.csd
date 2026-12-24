<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-ringmod.csd: Ring Modulation
; Joe Ciarcia. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; RING MODULATION
; FLOW CHART ON PAGE 82 OF "COMPUTER MUSIC"
; FIGURE 3.15

          instr     1
amod      oscili    .854, 440, 1
acar      oscili    amod, 440, 1
          outall    acar
          endin
</CsInstruments>
<CsScore>
; RING MODULATION
; Flow chart on page 82 of "computer music"
; FIGURE 3.15

f 1 0 8192 10 1

i 1 0 4
e
</CsScore>
</CsoundSynthesizer>
