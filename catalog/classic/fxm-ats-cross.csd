<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-ats-cross.csd: Drums Filtered by a Fox
; Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1  ; "beats.ats" and "fox.ats" are created by atsa

ktime     line      0, p3, 4
ktime2    line      0, p3, 4
kline     expseg    0.001, .3, 1, p3-.3, 1
kline2    expseg    0.001, p3, 3
          ATSbufread ktime2, 1, "fox.ats", 20
aout      ATScross  ktime, 2, "beats.ats", 1, kline, 0.001 * (4 - kline2), 180
          outs      (aout*2)*.67, (aout*2)*.67

          endin
</CsInstruments>
<CsScore>
; sine wave.
f 1 0 16384 10 1

i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
