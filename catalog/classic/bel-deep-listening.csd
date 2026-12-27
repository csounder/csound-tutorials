<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bel-deep-listening.csd: Deep Listening Space
; Steven Yi. From The Csound Catalog: Dr.B's Bela Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

ga1       init      0
ga2       init      0
gkdel     init      .7                     ; Level of the long echoes, 0 to 1
gkFb      init      .9                     ; How much comes back, 0 to 0.95
          instr     1
kdry      init      .51                    ; Dry level, 0 to 1
kwet      init      .4                     ; Wet level, 0 to 1
asig      diskin2   "guitar.wav", 1, 0, 1  ; the live input
          outs      asig*kdry, asig*kdry
ga1       =         ga1+asig*kwet
ga2       =         ga2+asig*kwet
          endin

          instr     2                      ; a long reverb that feeds a delay of two seconds
afb0      init      0
afb1      init      0
al, ar    reverbsc  ga1, ga2, .95, 5000
a1        =         tanh(al)+afb0
a2        =         tanh(ar)+afb1
afb0      vdelay    a1*gkFb, 2000, 10000
afb1      vdelay    a2*gkFb, 2000, 10000
          outs      a1*gkdel*.5, a2*gkdel*.5
ga1       =         0
ga2       =         0
          endin
</CsInstruments>
<CsScore>
i 1 0 10
i 2 0 26
e
</CsScore>
</CsoundSynthesizer>
