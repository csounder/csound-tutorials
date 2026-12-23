<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2815.csd: A Changing Spectral Envelope
; Richard Karpen. From The Csound Book, chapter 28. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr  2815       ; VPVOC
iend      =      p4
ktime     line   0, p3, iend
          tableseg 2, p3*.5, 3, p3*.5, 4
asig      vpvoc  ktime, 1, "hellorcb.pvx"
          outall asig*1.1
          endin
</CsInstruments>
<CsScore>
f2   0  512   7 0 100 0 1 1 1 0 410 0 ; one component
f3   0  512   5 1 256 .001 256 .001   ; lowpass
f4   0  512   5 1 256 .001 256 1      ; notch

; ins   strt  dur  srcdur
i 2815  0     10   2.28
</CsScore>
</CsoundSynthesizer>
