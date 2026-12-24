<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mikelson-firsttest.csd: Simple Pluck Working?
; Hans Mikelson. From The Csound Catalog: Mikelson Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; SIMPLE PLUCK WORKING ?
          instr     1
icps      =         p4
kcps      =         icps
aout      pluck     .458, kcps, icps, 0, 1
          outs      aout, aout
          endin
</CsInstruments>
<CsScore>
; simpletest.sco
; just draw a bunch of gen 10s and pluck for ten seconds
f 1 0 1024 10 1
f 2 0 1024 10 2
f 3 0 1024 10 3
f 4 0 1024 10 4
i 1 0 10 100
</CsScore>
</CsoundSynthesizer>
