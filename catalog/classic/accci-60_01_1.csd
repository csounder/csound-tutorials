<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; accci-60_01_1.csd: Four Partials, a Test Tone
; John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ACCCI:      60_01_1.ORC
; synthesis:  phase vocoder(60)
; testfiles(01)
; 4 partials, 1 second(1)
; coded:      jpg 8/93

          instr     1  ; *****************************************************************
iamp      =         p4
ifq       =         p5

a1        oscil     iamp, ifq, 11
          outall    a1
          endin
</CsInstruments>
<CsScore>
; ACCCI: 60_01_1.SCO
; coded: jpg 8/93

; GEN functions
; carrier
f 11 0 2048 10 1 1 1 1  ; 4 partials

; score

;      idur  iamp   ifq
i 1 0 1 .244 1000
e
</CsScore>
</CsoundSynthesizer>
