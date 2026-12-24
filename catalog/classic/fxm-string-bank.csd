<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-string-bank.csd: Sixteen Strings Listen
; Steven Cook. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                               ; 'Streson' resonator bank
ilevl     =         p4/10                           ; Output level (roughly scaled)
ipitch1   =         (p5 < 20 ? cpspch(p5) : p5)     ; Filter 1 freq
ipitch2   =         (p6 < 20 ? cpspch(p6) : p6)     ; Filter 2 freq
ipitch3   =         (p7 < 20 ? cpspch(p7) : p7)     ; Filter 3 freq
ipitch4   =         (p8 < 20 ? cpspch(p8) : p8)     ; Filter 4 freq
ipitch5   =         (p9 < 20 ? cpspch(p9) : p9)     ; Filter 5 freq
ipitch6   =         (p10 < 20 ? cpspch(p10): p10)   ; Filter 6 freq
ipitch7   =         (p11 < 20 ? cpspch(p11) : p11)  ; Filter 7 freq
ipitch8   =         (p12 < 20 ? cpspch(p12) : p12)  ; Filter 8 freq
ipitch9   =         (p13 < 20 ? cpspch(p13) : p13)  ; Filter 9 freq
ipitch10  =         (p14 < 20 ? cpspch(p14) : p14)  ; Filter 10 freq
ipitch11  =         (p15 < 20 ? cpspch(p15) : p15)  ; Filter 11 freq
ipitch12  =         (p16 < 20 ? cpspch(p16): p16)   ; Filter 12 freq
ifdbk     =         p17                             ; Filter bandwidth
ain       diskin2   "fox.wav", 1, 0, 1              ; the live input
ares1     streson   ain*0.5, ipitch1, ifdbk
ares2     streson   ain*0.5, ipitch2, ifdbk
ares3     streson   ain*0.5, ipitch3, ifdbk
ares4     streson   ain*0.5, ipitch4, ifdbk
ares5     streson   ain*0.5, ipitch5, ifdbk
ares6     streson   ain*0.5, ipitch6, ifdbk
ares7     streson   ain*0.5, ipitch7, ifdbk
ares8     streson   ain*0.5, ipitch8, ifdbk
ares9     streson   ain*0.5, ipitch9, ifdbk
ares10    streson   ain*0.5, ipitch10, ifdbk
ares11    streson   ain*0.5, ipitch11, ifdbk
ares12    streson   ain*0.5, ipitch12, ifdbk
aout      =         ares1 + ares2 + ares3 + ares4 + ares5 + ares6 +ares7 + ares8 + ares9 + ares10 + ares11 + ares12
          outall    aout * ilevl
          endin
</CsInstruments>
<CsScore>
; Pitches <20.00=cpspch, >20.00=Hz
;   Strt Leng Levl Ptch1 Ptch2 Ptch3 Ptch4 Ptch5 Ptch6 Ptch7 Ptch8 Ptch9 Ptch10 Ptch11 Ptch12 Feedback
i 1 0.00 40.0 0.70 87.31 110   138.6 155.6 174.6 220   277.2 329.6 740   880    2489   3520   .999
</CsScore>
</CsoundSynthesizer>
