<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; accci-01_01_4.csd: One Oscillator with linen
; John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ACCCI:      01_01_4.ORC
; synthesis:  simple(01)
; basic instrument(01),
; envelope through LINEN unit generator(4)
; coded:      jpg 10/93

          instr     1  ; *****************************************************************
idur      =         p3
iamp      =         p4
ifq       =         p5
if1       =         p6
irise     =         p7
idec      =         p8

a2        linen     iamp, irise, idur, idec
a1        oscili    a2, ifq, if1
          outall    a1
          endin
</CsInstruments>
<CsScore>
; ACCCI: 01_01_4.SCO
; coded: jpg 10/93

; GEN functions
; waveform
f 1 0 512 10 1

; score

;   start idur iamp ifq if1 irise idec
i 1 0     1    .244 440 1   .2    .3
i 1 2     1    .    .   .   .1    .1
i 1 4     1    .    220 .   .05   .2
i 1 6     1    .    .   .   .3    .4  ; string like

e
</CsScore>
</CsoundSynthesizer>
