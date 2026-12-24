<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syn-bl-tanh.csd: Two Smooth Steps Compared
; Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
          if p5 == 2 then
iscal     =         0.5
          else
iscal     =         1
          endif
icps      =         p4
imainlobezero =         22050
iwindowwidth =         4.5/imainlobezero
icorrect  =         .5*iwindowwidth*icps
aramp     phasor    -icps, icorrect
aindex    =         1/icps/iwindowwidth*aramp
aread     tablei    aindex, p5, 1
aout      =         aread*iscal-aramp+icorrect
adeclick  linseg    0, 1/icps, 1, p3-2/icps, 1, 1/icps, 0
          outs      adeclick*aout, adeclick*aout
          endin
</CsInstruments>
<CsScore>
f 1 0 65537 -9 .5 -.59814453125 90 1.5 .11962890625 90 2.5 -.02392578125 90 3.5 .00244140625 90
f 2 0 65537 "tanh" -3.14 +3.14
i 1 0 1 220  1
i 1 + 1 220  2
i 1 + 1 440  1
i 1 + 1 440  2
i 1 + 1 880  1
i 1 + 1 880  2
i 1 + 1 1760 1
i 1 + 1 1760 2
</CsScore>
</CsoundSynthesizer>
