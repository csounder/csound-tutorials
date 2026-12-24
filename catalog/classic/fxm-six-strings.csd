<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-six-strings.csd: Six Strings Listen
; Steven Cook. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                              ; 'Streson' resonator bank
ilevl     =         p4/10                          ; Output level (roughly scaled)
ipitch1   =         (p5 < 20 ? cpspch(p5) : p5)    ; Filter 1 freq
ipitch2   =         (p6 < 20 ? cpspch(p6) : p6)    ; Filter 2 freq
ipitch3   =         (p7 < 20 ? cpspch(p7) : p7)    ; Filter 3 freq
ipitch4   =         (p8 < 20 ? cpspch(p8) : p8)    ; Filter 4 freq
ipitch5   =         (p9 < 20 ? cpspch(p9) : p9)    ; Filter 5 freq
ipitch6   =         (p10 < 20 ? cpspch(p10): p10)  ; Filter 6 freq
ifdbk     =         p11                            ; Filter bandwidth
ain       diskin2   "fox.wav", 1, 0, 1             ; the live input
ares1     streson   ain, ipitch1, ifdbk
ares2     streson   ain, ipitch2, ifdbk
ares3     streson   ain, ipitch3, ifdbk
ares4     streson   ain, ipitch4, ifdbk
ares5     streson   ain, ipitch5, ifdbk
ares6     streson   ain, ipitch6, ifdbk
aout      =         ares1 + ares2 + ares3 + ares4 + ares5 + ares6
          outall    aout*ilevl
          endin
</CsInstruments>
<CsScore>
; Pitches <20.00=cpspch, >20.00=Hz
;   Strt  Leng Levl Ptch1 Ptch2 Ptch3 Ptch4 Ptch5 Ptch6 Feedback
i 1 0.00  4.47 0.66 220   473   1023  1777  2345  3333  0.99
i 1 6.00  .    .    55    56    57    58    59    60    .
i 1 12.00 .    .    07.00 07.07 08.00 08.03 08.07 09.00 .
</CsScore>
</CsoundSynthesizer>
