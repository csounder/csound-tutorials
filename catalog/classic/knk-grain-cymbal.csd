<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; knk-grain-cymbal.csd: Cymbal from Grains
; Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvL     init      0
garvR     init      0

ifrq      =         263
gicym1    ftgen     0, 0, 8, -2, 1.0000, 1.4471, 1.6170, 1.9265, 2.5028, 2.6637
gicym2    ftgen     0, 0, 32768, -27, 0, 0dbfs, 1, 0, 16383, 0, 16384, -0dbfs, 16385, 0 ; , -32768, 0, 0, 32767, 0
; x    y   x y  x    y  x      y     x    y
ifrq      =         340
itrns[]   init      6
itrndx    =         0
          until (itrndx >= lenarray(itrns)) do
itr       =         int(0.5 + (ftlen(gicym2) * 2) / (sr / (ifrq * table(itrndx, gicym1))))
itrns[itrndx] =         itr
itrndx    +=        1
          od
gicym3    ftgen     0, 0, 65536, -31, gicym2, itrns[0], 1, 0, itrns[1], 1, 0, itrns[2], 1, 0, itrns[3], 1, 0, itrns[4], 1, 0, itrns[5], 1, 0
gicym4    ftgen     0, 0, 4096, 16, 1, 4096, -2, 0.0001

; stereo version
          opcode    declickrst, aa, aajjoj
itie      tival
ainL, ainR, irisetime, idectime, itype, iinvert xin
irisetm   =         (irisetime == -1 ? 0.003 : irisetime)
idectm    =         (idectime == -1 ? 0.08 : idectime)
          if (iinvert != -1) then
aenv1     transegr  itie, 0.003, 0, 1, irisetm, -itype, iinvert, 0, 0, iinvert, idectm, itype, 1
aenv2     linseg    1, abs(p3)+idectm-0.004, 1, 0.004, (p3 < 0 ? 1 : 0) ; transegr 1,0,0,1,0.08,0,0
aenv      =         aenv2 * aenv1
          else
aenv      transegr  itie, irisetm, itype, 1, 0, 0, 1, idectm, itype, 0
          endif
          xout      ainL * aenv, ainR * aenv                    ; apply envelope and write output
          endop

          opcode    envrst, aa, aaooo
ainL, ainR, ishape, iinvdec, iinvrise xin
          if (ishape == 0) then
irise, idec, itype, iinvert =         -1, -1, 0, -1             ; --
          elseif (ishape >= 1) then                             ; ->
irise, idec, itype, iinvert =         -1, abs(p3)+(ishape - 1), -(ishape - 1), -1
          elseif (ishape <= -1) then                            ; <-
irise, idec, itype, iinvert =         abs(p3), 0.004, abs(ishape) - 1, -1
          elseif (ishape > 0) then                              ; <>
irise, idec, itype, iinvert =         abs(p3)*ishape, abs(p3)*ishape, ishape*7, -1
          elseif (ishape < 0) then                              ; ><
irise, idec, itype, iinvert =         abs(p3 * (iinvrise == 0 ? 0.5 : iinvrise)), \
                      (iinvdec == 0 ? abs(p3)*0.5 : iinvdec), (1 - abs(ishape)) * 7, abs(ishape) ;
          else
          endif
aresL, aresR declickrst ainL, ainR, irise, idec, itype, iinvert ; [, irisetime, idectime, itype, iinvert]
          xout      aresL, aresR
          endop

          opcode    cymbal, aaa, kPPp
kamp, kpitfac, kdens, iatt xin

          if kdens < 0 then
kdens1    =         abs(kdens)
kdens2    =         kdens1
          else
kdens1    =         linlin:k(kdens, 0.05, 200)
kdens2    =         linlin:k(kdens, 0.05, 500)
          endif

a1        grain3    (sr / 65536) * kpitfac, 0.5, 0, 0.5, 0.2, kdens1, 100, gicym3, gicym4, 0, 0, 0, 18
a2l       grain3    sr / 65536 * kpitfac, 0.5, 0, 0.5, 0.04, kdens2, 100, gicym3, gicym4, 0, 0, 0, 18
a2r       grain3    sr / 65536 * kpitfac, 0.5, 0, 0.5, 0.04, kdens2, 100, gicym3, gicym4, 0, 0, 0, 18

a1        pareq     a1, 500, 0, 1.5, 1
a2l       pareq     a2l, 500, 0, 1.5, 1
a2r       pareq     a2r, 500, 0, 1.5, 1
a1        butterbp  a1, 11000, 7000
a1        butterlp  a1, limit:i(sr/3, 100, sr/2)
a2l       butterlp  a2l, limit:i(sr/2, 100, sr/2)
a2r       butterlp  a2r, limit:i(sr/2, 100, sr/2)
a1        *=        2.5

; ;attack
attk      distort1  a1, 1.3, 1, 0.7, 0.2
attk      limit     attk, -0dbfs + 0.05, 0dbfs - 0.05
a1        ntrpol    a1, attk, linseg:k(1 * iatt, 0.006, 0)

          xout      a2l * kamp * 100, a1 * kamp * 100, a2r * kamp * 100
          endop

; convenience wrapper around cymbal. Stereo with enveloping.
          opcode    cymst, aa, kPPpp
kamp, kpitfac, kdens, ishape, iatt xin
aL, aC, aR cymbal    kamp, kpitfac, kdens, iatt
aL, aR    envrst    aL, aR, ishape                              ; [,ishape, iinvdec, iinvrise]
aC        *=        transeg(1, 0.15, -2, 0.3, p3-0.5, 1, 0)

aL        *=        abs(1 - iatt * 0.5)
aR        *=        abs(1 - iatt * 0.5)

aL        =         aL+aC
aR        =         aR+aC

          xout      aL, aR
          endop

          instr     1
icps      =         cpsmidinn(p4)
iamp      =         p5 / 127 * 0.4
kpit      init      1                                           ; Pitch, 0.5 to 3
kdens     init      1                                           ; Density, 0.1 to 1
ksend     init      0.15                                        ; Reverb, 0 to 1
aL, aR    cymst     iamp*.8, kpit*icps/261.6, kdens, -.2, 1
          outs      aL, aR
garvL     =         garvL + aL * ksend
garvR     =         garvR + aR * ksend
          endin

          instr     99                                          ; a hall for all the notes
aL, aR    reverbsc  garvL, garvR, 0.8, 9000
          outs      aL, aR
          clear     garvL, garvR
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0   2    60 90
i 1  1   2    60 75
i 1  1.5 2    67 85
i 1  2   2    60 80
i 1  3   2    55 100
i 1  3.5 2    60 90
i 1  4   2    64 75
i 1  4.5 2    67 85
i 1  5   3    72 80
i 1  6   5    48 100
i 99 0   13.5
e
</CsScore>
</CsoundSynthesizer>
