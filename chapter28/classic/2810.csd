<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2810.csd: PVREAD: Additive Synthesis
; Richard Karpen. From The Csound Book, chapter 28. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

              instr   2810  ; PVREAD: ADDITIVE SYNTHESIS
iend          =       p4
ktime         line    0, p3, iend
kfreq1, kamp1 pvread  ktime, "hellorcb.pvx", 40
kfreq2, kamp2 pvread  ktime, "hellorcb.pvx", 45
aosc1         oscili  kamp1*16, kfreq1*.40, 1
aosc2         oscili  kamp2*16, kfreq2*.45, 1
              outall  aosc1+aosc2
              endin
</CsInstruments>
<CsScore>
f1   0  16384 10 1 ; sine

; ins   strt  dur   srcdur
i 2810  0     22.8  2.28
</CsScore>
</CsoundSynthesizer>
