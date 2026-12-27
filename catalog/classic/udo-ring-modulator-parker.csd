<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; udo-ring-modulator-parker.csd: A Ring of Diodes
; Steven Yi. From The Csound Catalog: User-Defined Opcodes. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    ringmod, a, aa
ain, acarrier xin
itab      chnget    "ringmod.table"
; TABLE INIT
          if(itab == 0) then
; generate table according to formula 2 in document
itablen   =         2^16
itab      ftgen     0, 0, itablen, -2, 0
i_vb      =         0.2
i_vl      =         0.4
i_h       =         .1
i_vl_vb_denom =         ((2 * i_vl) - (2 * i_vb))
i_vl_add  =         i_h * ( ((i_vl - i_vb)^2) / i_vl_vb_denom)
i_h_vl    =         i_h * i_vl
indx      =         0
          chnset    itab, "ringmod.table"
ihalf     =         itablen / 2
          until (indx >= itablen) do
iv        =         (indx - ihalf) / ihalf
iv        =         abs(iv)
          if(iv <= i_vb) then
          tableiw   0, indx, itab, 0, 0, 2
          elseif(iv <= i_vl) then
ival      =         i_h * ( ((iv - i_vb)^2) / i_vl_vb_denom)
          tableiw   ival, indx, itab, 0, 0, 2
          else
ival      =         (i_h * iv) - i_h_vl + i_vl_add
          tableiw   ival, indx, itab, 0, 0, 2
          endif
indx      +=        1
          od
          endif
; END TABLE INIT
ain1      =         (ain * .5)
acar2     =         acarrier + ain1
ain2      =         acarrier - ain1
asig1     table3    acar2, itab, 1, 0.5
asig2     table3    -acar2, itab, 1, 0.5
asig3     table3    ain2, itab, 1, 0.5
asig4     table3    -ain2, itab, 1, 0.5
asiginv   =         -(asig3 + asig4)
aout      sum       asig1, asig2, asiginv
          xout      aout
          endop

          instr     1
kFreq     init      180                 ; Carrier frequency, 20 to 2000
kLevel    init      0.8                 ; Carrier level, 0 to 1.5
kDrive    init      2                   ; Drive, 0.5 to 6
kMix      init      0.9                 ; Mix, 0 to 1
ain       diskin2   "fox.wav", 1, 0, 1  ; the live input
acar      poscil    kLevel, kFreq
aring     ringmod   ain*kDrive, acar
aout      =         ain*(1-kMix)+aring*kMix*2
          outs      aout, aout
          endin
</CsInstruments>
<CsScore>
i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
