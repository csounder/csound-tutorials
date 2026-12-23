<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; accci-60_22_3.csd: Phase Vocoder: Scrubbing the Santur
; John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ACCCI:      60_22_3.ORC
; synthesis:  phase vocoder(60)
; ktimpnt variable(22)
; pointer control by LFO, santur1.pvc(3)
; coded:      jpg 12/93

          instr     1  ; *****************************************************************
idur      =         p3
ifildur   =         5  ; original audio file length

ktimpnt   oscil     ifildur/20, .25, 1, .75
ktimpnt   =         ktimpnt + ifildur/2
aout      pvoc      ktimpnt, 1.0, "santur1.pvc"
          outall    aout
          endin
</CsInstruments>
<CsScore>
; ACCCI: 60_22_3.SCO
; coded: jpg 12/93

; GEN functions
f 1 0 1024 10 1  ; sinus

; score
; idur

i 1 0 5
e
</CsScore>
</CsoundSynthesizer>
