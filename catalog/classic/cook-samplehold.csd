<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-samplehold.csd: Sample and Hold
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1   ; Audio rate Sample1 & Hold
          setksmps  1

ilevel    =         p4  ; Output level
irate1    =         p5  ; Start S&H rate
irate2    =         p6  ; End S&H rate

krate     line      irate1, p3, irate2
ain       soundin   "dl_break1.aif"
agate     oscil     1, krate, 1
ash       samphold  ain, agate

          outall    ash*ilevel

          endin
</CsInstruments>
<CsScore>
f 1 0 128 -7 1 8 1 0 0 120 0  ; Spike for trigger

;   Strt Leng Levl Rate1 Rate2
i 1 0.00 1.47 1.00 5000  250
e
</CsScore>
</CsoundSynthesizer>
