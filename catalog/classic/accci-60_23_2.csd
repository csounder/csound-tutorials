<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; accci-60_23_2.csd: Phase Vocoder: Speech Changing Pitch
; John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ACCCI:      60_23_2.ORC
; synthesis:  phase vocoder(60)
; kfmod variable(23)
; transposition control by LINSEG, speech1.pvc(2)
; coded:      jpg 12/93

          instr     1               ; *****************************************************************
idur      =         p3
ibeg      =         p4
ifqsc     =         cpspch(p5)/200  ; scale frequency down, towards unity
imid      =         p6              ; assuming fundamental of 200 Hz...
iend      =         p7

ktimpnt   line      0, idur, 5.1
kfmod     linseg    ibeg, idur/2, imid, idur/2, iend
aout      pvoc      ktimpnt, ifqsc*kfmod, "speech1.pvc"
          outall    aout
          endin
</CsInstruments>
<CsScore>
; ACCCI: 60_23_2.SCO
; coded: jpg 12/93

; score
;            idur  ibeg    ipch  imid   iend
i 1 0.0 5 .5 8.00 .4  .8
i 1 +   . .9 7.09 1.0 .7
e
</CsScore>
</CsoundSynthesizer>
