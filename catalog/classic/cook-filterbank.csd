<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-filterbank.csd: Filter Bank: Tube, Plate and Bells
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                              ; 'Reson' filter bank - Based on the 'FilterBank' plug-in by
; Michael Norris for SoundEffects/SoundMaker.

ilevl     =         p4/6000                        ; Output level (roughly scaled)
ipitch1   =         (p5 < 20 ? cpspch(p5) : p5)    ; Filter 1 freq
ipitch2   =         (p6 < 20 ? cpspch(p6) : p6)    ; Filter 2 freq
ipitch3   =         (p7 < 20 ? cpspch(p7) : p7)    ; Filter 3 freq
ipitch4   =         (p8 < 20 ? cpspch(p8) : p8)    ; Filter 4 freq
ipitch5   =         (p9 < 20 ? cpspch(p9) : p9)    ; Filter 5 freq
ipitch6   =         (p10 < 20 ? cpspch(p10): p10)  ; Filter 6 freq
iband     =         p11                            ; Filter bandwidth

ain       soundin   "dl_break5.aif"
ares1     reson     ain, ipitch1, iband
ares2     reson     ain, ipitch2, iband
ares3     reson     ain, ipitch3, iband
ares4     reson     ain, ipitch4, iband
ares5     reson     ain, ipitch5, iband
ares6     reson     ain, ipitch6, iband
aout      =         ares1 + ares2 + ares3 + ares4 + ares5 + ares6

          outall    aout*ilevl

          endin
</CsInstruments>
<CsScore>
; Pitches >10.00=Hz, >10.00=cpspch

;   Strt Leng Levl Ptch1 Ptch2 Ptch3 Ptch4 Ptch5 Ptch6 Bandwidth
i 1 0.00 1.47 0.18 220   342   489   568   610   720   10  ; Large tube
i 1 2.00 .    11.0 2000  2840  4290  5833  8256  13500 20  ; Ceramic plate
i 1 4.00 .    50.0 8000  9500  10000 12000 14000 14800 20  ; Small bell
i 1 6.00 .    0.15 68    1268  2866  3384  4500  9056  20  ; Large bell
i 1 8.00 .    0.45 08.00 08.07 09.00 09.03 09.07 10.00 20  ; C minor
e
</CsScore>
</CsoundSynthesizer>
