<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-one-delay.csd: A String Is a Delay with Feedback
; Victor Lazzarini. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
ifr       =         cpspch(p4)
kamp      linseg    1, 1/ifr, 0.001
asig      rand      kamp
adp       delayr    1
atap      deltapi   1/ifr
          delayw    asig+atap*0.999
          outall    atap*0.5
          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1
i 1 0 3 9.05
</CsScore>
</CsoundSynthesizer>
