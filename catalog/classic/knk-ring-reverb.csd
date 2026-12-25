<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; knk-ring-reverb.csd: Nested Allpass Reverberator
; Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    rescale, i, iiiii
ival, ioldmin, ioldmax, inewmin, inewmax xin

ioldrange =         ioldmax - ioldmin
inewrange =         inewmax - inewmin
ioldsize  =         ival - ioldmin

          xout      (inewrange / ioldrange) * ioldsize + inewmin
          endop

; a wrapper around a power curve really.
; ipower < 0.5 = convex fast to approach 1
; ipower > 0.5 - concave slow to approach 1
; expects ival to be between 0 - 1. Other values allowed, and might be useful...
; if ipower == 0.5 or 1.00 returns the value unchanged (straight line)
; defaults to a straight line.
          opcode    curve, i, ip
ival, ipower0 xin
ipower    =         ipower0

          if (ipower == 1) then
ipower    =         1
          elseif (ipower == 0.5) then
ipower    =         1
          elseif ipower > 0.5 then
ipower    =         rescale(ipower, 0.5, 1.0, 1, 3.5)
          else
ipower    =         ipower * 2
          endif

          xout      ival ^ ipower
          endop

; a ringy reverb
          opcode    ringverb, a, apVp
ain, itail, kmix, idepth xin
afdbk     init      0
imaxdepth =         idepth
idepmod   =         curve(itail/idepth, 0.27765)
idepth1a  =         curve(itail*0.197, 0.5/imaxdepth) * idepmod
idepth2a  =         curve(itail*0.1232, 0.5/imaxdepth) * idepmod
idepth1b  =         curve(itail*0.19311, 0.5/imaxdepth) * idepmod
idepth2b  =         curve(itail*0.116, 0.5/imaxdepth) * idepmod
ares1     nestedap  ain+afdbk*0.4, 2, imaxdepth, idepth1a, 0.31, idepth2a, 0.21
ares2     nestedap  ares1*0.5, 2, imaxdepth, idepth1b, 0.21, idepth2b, 0.11
afdbk     tone      ares1, 7000*kmix
          if idepth > 1 then
ares3     ringverb  ares1*0.9, itail, kmix*0.5, idepth-1
ares2     =         ares2+ares3
          endif
aout      ntrpol    ares2, ain, kmix
          xout      aout
          endop

          instr     1
kdry      init      0.2  ; Dry, 0 to 1
ain       diskin2   "drumloop.aif", 1, 0, 1
asig      ringverb  ain, 3, kdry, 2
          outs      asig*2.2, asig*2.2
          endin
</CsInstruments>
<CsScore>
i 1 0 24
e
</CsScore>
</CsoundSynthesizer>
