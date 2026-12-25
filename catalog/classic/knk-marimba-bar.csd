<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; knk-marimba-bar.csd: Marimba Bar
; Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvL     init      0
garvR     init      0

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

gi_mpft1  ftgen     0, 0, 512, 5, 1, 512, 0.0001  ; used in marb UDO

; based on Iain McCurdy's uniform_wooden_bar from modeUDOs.csd, 2012
          opcode    marb, a, iii
iamp0, ibasfrq, iqp xin
iamp      =         iamp0
iamp      =         iamp * curve(ibasfrq / 600, 0.15)
iq        =         140

ain       osciln    iamp, iq*1.6, gi_mpft1, 1
amix      init      0
kfrq      =         ibasfrq*1
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, iq*iqp
amix      =         amix + asig
          endif
kfrq      =         ibasfrq*2.572
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, iq*iqp
amix      =         amix + asig
          endif
kfrq      =         ibasfrq*4.644
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, iq*iqp
amix      =         amix + asig
          endif
kfrq      =         ibasfrq*6.984
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, iq*iqp
amix      =         amix + asig
          endif
kfrq      =         ibasfrq*9.723
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, iq*iqp
amix      =         amix + asig
          endif
kfrq      =         ibasfrq*12
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, iq*iqp
amix      =         amix + asig
          endif
          xout      amix*iamp*0.166667
          clear     amix
          endop

          instr     1
icps      =         cpsmidinn(p4)
iamp      =         p5 / 127 * 0.4

ksend     init      0.15                          ; Reverb, 0 to 1
asig      marb      iamp*2, icps, 1
aL        =         asig
aR        =         asig
          outs      aL*.57, aR*.57
garvL     =         garvL + aL * ksend
garvR     =         garvR + aR * ksend
          endin

          instr     99                            ; a hall for all the notes
aL, aR    reverbsc  garvL, garvR, 0.8, 9000
          outs      aL*.57, aR*.57
          clear     garvL, garvR
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0   0.8 60 90
i 1  0.4 0.8 64 75
i 1  0.8 0.8 67 85
i 1  1.2 1.2 72 80
i 1  1.8 0.8 71 100
i 1  2.2 0.8 67 90
i 1  2.6 0.8 65 75
i 1  3   1   62 85
i 1  3.6 3   60 80
i 1  3.6 3   64 100
i 1  3.6 3   67 90
i 1  3.6 3   76 75
i 99 0   9.1
e
</CsScore>
</CsoundSynthesizer>
