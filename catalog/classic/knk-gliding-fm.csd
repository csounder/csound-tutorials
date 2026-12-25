<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; knk-gliding-fm.csd: FM Voice for Tied Notes
; Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvL     init      0
garvR     init      0

gk_tempo  init      60

          opcode    rescale, i, iiiii
ival, ioldmin, ioldmax, inewmin, inewmax xin

ioldrange =         ioldmax - ioldmin
inewrange =         inewmax - inewmin
ioldsize  =         ival - ioldmin

          xout      (inewrange / ioldrange) * ioldsize + inewmin
          endop

; return the duration in seconds for the duration measured by clock tempo.
; e.g. If tempo = 120, tempodur(3) => 1.5
          opcode    tempodur, i, p
idur      xin
iresult   divz      60, i(gk_tempo), -1
          xout      iresult * idur
          endop

gi_altfm  ftgen     0, 0, 17, 2, 0, .2, .3, 0.8, 1.0, 0.8, 0.5, 0.2, 0, -0.3, -0.5, -0.8, -1.0, -0.9, -0.7, -0.3, 0 ; casio

          opcode    slidefm, a, iiijo
iamp, ifrq, imodval, islidetime0, ifn0 xin
islidetime =         islidetime0
ifn       =         ifn0

imod      rescale   imodval, 0, 1, 0, 1000

          if (islidetime <= 0) then
islidetime =         (abs(p3)) * 0.3
          else
islidetime =         tempodur(islidetime)
          endif

ifn       =         (ifn == 0 ? gi_altfm : ifn)

          tigoto    tieinit

ibegpitch =         ifrq
iprevpitch =         ifrq
ibegamp   =         iamp
iprevamp  =         iamp
ibegint   =         imod
iprevint  =         imod
ibegvib   =         0
iendvib   =         imodval

          goto cont

tieinit:

ibegpitch =         iprevpitch
iprevpitch =         ifrq
ibegamp   =         iprevamp
iprevamp  =         iamp
ibegint   =         iprevint
iprevint  =         imod
ibegvib   =         iendvib
iendvib   =         imodval

cont:

kvibcontour linseg    ibegvib, abs(p3*0.3), ibegvib, abs(p3*0.5), iendvib
kvib      vibr      kvibcontour, 5, -1
kvib      portk     kvib, 0.08, -1

kpitchenv linseg    ibegpitch, islidetime, ifrq
kampenv   transeg   ibegamp, islidetime, 2, iamp
kintensity transeg   ibegint, islidetime, 0.5, imod

a1        oscili    kampenv + (kvib * 0.1), kpitchenv + kvib, -1, -1
aout      oscili    kampenv, kpitchenv+(a1*kintensity), ifn, -1

          xout      aout
          endop

          instr     1
icps      =         cpsmidinn(p4)
iamp      =         p5 / 127 * 0.4
kmod      init      0.3                                         ; Modulation, 0 to 1
ksend     init      0.15                                        ; Reverb, 0 to 1
asig      slidefm   iamp, icps, i(kmod), .1
aL        =         asig
aR        =         asig
          outs      aL*.65, aR*.65
garvL     =         garvL + aL * ksend
garvR     =         garvR + aR * ksend
          endin

          instr     99                                          ; a hall for all the notes
aL, aR    reverbsc  garvL, garvR, 0.8, 9000
          outs      aL*.65, aR*.65
          clear     garvL, garvR
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0 4    48 90
i 1  0 4    60 75
i 1  0 2    64 85
i 1  0 4    67 80
i 1  2 2    65 100
i 1  4 4    43 90
i 1  4 2    59 75
i 1  4 4    62 85
i 1  4 4    67 80
i 1  6 2    60 100
i 1  8 5    48 90
i 1  8 5    60 75
i 1  8 5    64 85
i 1  8 5    72 80
i 99 0 15.5
e
</CsScore>
</CsoundSynthesizer>
