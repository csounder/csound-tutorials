<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-strset.csd: Names for Sound Files
; Unknown author. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; strset.orc

          strset    1, "hellorcb.aif"
          strset    2, "oboe.aif"

          instr     1
          seed      p7
k1        gauss     p5
k2        gauss     p6
aenv      linseg    1, p3-.05, 1, .05, 0, .01, 0
a1        oscili    p4/2, 333, 1
a2        oscili    p4/2, 333+k1, 1
a3        oscili    p4/2, 333+k2, 1
a4        soundin   p8
amix      =         (a4*(a1+a2+a3))*aenv
amix      balance   amix, a4
          outall    (amix)*.44

          endin
</CsInstruments>
<CsScore>
; strset.sco

f 1 0 1024 10 1

i 1 0 2 1000 3000 5 10000 1
i 1 4 2 1000 3000 5 10000 2
</CsScore>
</CsoundSynthesizer>
