<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rcb-speech-pvoc.csd: A Voice in Five Slow Seconds
; Unknown author. From The Csound Catalog: Processing Studies. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2801
ifreqscale =         1
ispecwp   =         0
ktime     line      0, p3, 1
apv       pvoc      ktime, 1, "hamlet.pvc", ispecwp
          outall    apv*2.4
          endin
</CsInstruments>
<CsScore>
i 2801 0 5
</CsScore>
</CsoundSynthesizer>
