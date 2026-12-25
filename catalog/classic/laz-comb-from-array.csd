<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-comb-from-array.csd: A Comb Filter Without a Delay Opcode
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    FDelay, a, aki
          setksmps  1
asig, kg, idel xin
kpos      init      0
isize     =         idel > 1/sr ? round(idel*sr) : 1
adelay[]  init      isize
kg        =         abs(kg) < 1 ? kg : 0
ay        =         asig + adelay[kpos]*kg
          xout      adelay[kpos]
adelay[kpos] =         ay
kpos      =         kpos == isize-1 ? 0 : kpos+1
          endop

          instr     1
          if p4 == 0 then
asig      diskin2   "fox.wav", 1, 0, 1
          else
asig      mpulse    .7*p4, .5
          endif
aL        FDelay    asig, .7, .05  ; twenty repeats in a second: a low tone
aR        FDelay    asig, .7, .0067
          outs      linenr:a(asig*.3+aL*.3, .02, .3, .01), linenr:a(asig*.3+aR*.3, .02, .3, .01)
          endin
</CsInstruments>
<CsScore>
i 1 0 6 1
i 1 6 6 0
e
</CsScore>
</CsoundSynthesizer>
