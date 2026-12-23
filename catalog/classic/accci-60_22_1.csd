<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; accci-60_22_1.csd: Phase Vocoder: Santur at Its Own Speed
; John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ACCCI:      60_22_1.ORC
; synthesis:  phase vocoder(60)
; ktimpnt variable(22)
; pointer control by LINE, santur1.pvc(1)
; coded:      jpg 12/93

          instr     1           ; *****************************************************************
idur      =         p3

ktimpnt   line      0, idur, 5  ; original file is 5 seconds

aout      pvoc      ktimpnt, 1.0, "santur1.pvc"
          outall    aout
          endin

          instr     2           ; *****************************************************************
idur      =         p3

ktimpnt   line      5, idur, 0  ; play it backwards

aout      pvoc      ktimpnt, 1.0, "santur1.pvc"
          outall    aout
          endin
</CsInstruments>
<CsScore>
; ACCCI: 60_22_1.SCO
; coded: jpg 12/93

; score
; idur
i 1 0  5  ; original re-synthesized
i 2 7  5  ; backwards
i 1 15 15  ; blown up to 3 * original length
i 1 35 2.5  ; compressed to 1/2 of original length
e
</CsScore>
</CsoundSynthesizer>
