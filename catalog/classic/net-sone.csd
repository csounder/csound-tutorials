<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-sone.csd: Equally Loud?
; Unknown author. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; SONETEST.ORC

          instr     1

ifq       =         cpspch(p4+4)
isones    =         p5
asones    expseg    .1, .1, isones, p3-.11, isones, .01, .1
ares1     pow       asones/ifq, 3, 1
ires2     pow       10, -12
adb       =         10 * ((log((ares1) / ires2)) /log(10))
ampenv    =         ampdb(adb)
amp       =         ampenv
asig      oscili    amp, ifq, 1

          outs      asig/32768, asig/32768

          endin
</CsInstruments>
<CsScore>
; sonetest.sco

f 1 0 1024 10 1

; sones  !According to the equation these should sound equally loud!
i 1 0   1 1.00 2.816
i 1 1.5 1 2.00
i 1 3   1 3.00
i 1 4.5 1 4.00
i 1 6   1 5.00
i 1 7.5 1 6.00
i 1 9   1 7.00
i 1 10  1 8.00
e
</CsScore>
</CsoundSynthesizer>
