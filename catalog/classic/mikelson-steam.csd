<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mikelson-steam.csd: Steam
; Hans Mikelson. From The Csound Catalog: Mikelson Collection. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; STEAM

          instr     1

asig      init      1
kvar      randi     3000, .7
kfreq     =         3190+kvar
afun      rand      .029, 1000
asig      butterlp  afun+.9*asig, kfreq
          outall    asig
          endin
</CsInstruments>
<CsScore>
i 1 0 20
e
</CsScore>
</CsoundSynthesizer>
