<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; glasgow-curly.csd: Curly
; Neal Wade. From The Csound Catalog: University of Glasgow, students of Eduardo Miranda. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; CENTRE FOR MUSIC TECHNOLOGY - GLASGOW UNIVERSITY
; SOFTWARE SYNTHESIS AND COMPOSITION SYSTEMS
; TUTOR: DR MIRANDA
; STUDENT NAME: NEAL WADE
; INSTRUMENT: CURLY.ORC
; p3 = duration
; p4 = amplitude
; p5 = carrier frequency (fc)
; p6 = fm/fc
; p7 = maximum modulation index
; p8 = reverb mix

garev     init      0

          instr     1
kdenv     linseg    0, p3/2, 1, p3/2, 0
kfmenv    expon     1, p3, 5
ifm       =         p5*p6
id        =         ifm*p7
kmod      oscili    id*kdenv, kfmenv*ifm, 1
kfreq     line      1, p3, 10
a1        oscili    p4, kfreq*(p5+kmod), 1
          outall    a1/2
garev     =         garev+a1*p8
          endin

          instr     2
a1        reverb    garev, p4
          outall    a1/2
garev     =         0
          endin
</CsInstruments>
<CsScore>
; Centre for Music Technology - Glasgow University
; Software Synthesis and Composition Systems
; Tutor: Dr Miranda
; Student Name: Neal Wade
; Score for: curly.orc
f 1 0 4096 10 1
; pfields:
; p4 = amplitude
; p5 = carrier (fc)
; p6 = fm/fc ratio
; p7 = maximum modulation index
; p8 = reverb mix

i 1 0 6 1.46 150 5 1 .02
; pfields for reverb:
; p4 = amplitude scaler

i 2 0 7 1
e
</CsScore>
</CsoundSynthesizer>
