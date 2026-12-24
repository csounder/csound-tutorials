<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-lfotest.csd: FM with an LFO
; Joe Ciarcia. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; foscili   xamp,kcps,kcar,kmod,kndx,ifn
          instr     1
inote     =         cpspch(p4)
; p5            =         lfo amplitude
; p6            =         lfo freq

klfo      oscili    p5, p6, 1
afm       foscili   .854, inote + klfo, 1, 7, 5, 1
          outall    afm
          endin
</CsInstruments>
<CsScore>
; lfotest.sco
f 1 0 8192 10 1

; foscili xamp,kcps,kcar,kmod,kndx,ifn
; instr 1
; inote =cpspch(p4)
; p5 = lfo amplitude
; p6 = lfo freq

i 1 0 2 8 1 4
f 0 2.5
s
i 1 0 2 8 2 4
f 0 2.5
s
i 1 0 2 8 3 4
f 0 2.5
s
i 1 0 2 8 4 4
f 0 2.5
s
i 1 0 2 8 5 4
e
</CsScore>
</CsoundSynthesizer>
