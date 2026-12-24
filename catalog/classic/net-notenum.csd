<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-notenum.csd: High Notes Right, Low Notes Left
; Unknown author. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; I never came across this one, so in case anyone is thinking about
; {"notenumber" (here in cps) to panorama position}:
; this is a very easy way to get a full stereo image whithout having to
; add any special parameters
; orchestra

          instr     1

ipan      =         (.0005681*p4)  ; MULTIPLIER:"NOTENUMBER"(CPS!) TO PAN
; ADAPT FOR GREATER VALUES:1/FREQ;(CPS)
a1        oscil     .366, p4, 1
          outs      a1*ipan, a1*(1-ipan)

          endin
</CsInstruments>
<CsScore>
; score

f 1 0 8192 10 1
i 1 0 10 55
i 1 0 10 110
i 1 0 10 220
i 1 0 10 440
i 1 0 10 880
i 1 0 10 1760

e
</CsScore>
</CsoundSynthesizer>
