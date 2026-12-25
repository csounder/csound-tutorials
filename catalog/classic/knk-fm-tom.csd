<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; knk-fm-tom.csd: FM Tom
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

; ; Slightly modified toms from Hans Mickelson, 1999
          opcode    tomfm, a, iijjj
iamp, ifqc, ihit0, ifco0, irez0 xin
ihit      =         ihit0
ifco      =         ifco0
irez      =         irez0

ihit      =         ((ihit == -1) ? 0.18 : ihit)
ihit      =         ihit + 0.01
ifco      =         ((ifco == -1) ? 371 : 3000*tanh(tanh(ifco)))
irez      =         ((irez == -1) ? 0.5 : irez)
irez      =         rescale(irez, 0, 1, 5, 70)

ihamp     =         120 * tanh(iamp)

afqc1     expseg    1.9, ihit*0.5*abs(p3), 1.11, 0.2, 1      ; Pitch bend
afqc      =         afqc1*afqc1                              ; Pitch bend squared
aamp1     expseg    0.00001, 0.001, 1, abs(p3) - 0.08, 0.04, 0.08-0.001, 0.000001
aamp2     expseg    0.00001, 0.001, 1, abs(p3) * ihit, 0.01  ; Noise envelope
arnd1     noise     ihamp, 0.5                               ; Genrate noise
arnd      rezzy     arnd1, ifco, irez, 1                     ; High pass mode
asig1     oscili    1, afqc*ifqc*(1+arnd*aamp2)              ;
asig2     oscili    1, afqc*ifqc*(1.11+arnd*aamp2)           ; ,-1,-0.05;
asig      ntrpol    asig1, asig2, linseg:k(0.5, 0.7, 0.9)
aout      =         asig*iamp*aamp1                          ; *adclck ; Apply amp envelope and declick
aout      buthp     aout, 25

          xout      aout
          endop

          instr     1
icps      =         cpsmidinn(p4)
iamp      =         p5 / 127 * 0.4

ksend     init      0.15                                     ; Reverb, 0 to 1
asig      tomfm     iamp, icps, .18, .1, .5
aL        =         asig
aR        =         asig
          outs      aL, aR
garvL     =         garvL + aL * ksend
garvR     =         garvR + aR * ksend
          endin

          instr     99                                       ; a hall for all the notes
aL, aR    reverbsc  garvL, garvR, 0.8, 9000
          outs      aL, aR
          clear     garvL, garvR
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0   2    48 90
i 1  1   2    48 75
i 1  1.5 2    55 85
i 1  2   2    48 80
i 1  3   2    43 100
i 1  3.5 2    48 90
i 1  4   2    52 75
i 1  4.5 2    55 85
i 1  5   3    60 80
i 1  6   5    36 100
i 99 0   13.5
e
</CsScore>
</CsoundSynthesizer>
