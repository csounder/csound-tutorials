<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; knk-filtered-bass.csd: Bass through Five Resonances
; Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvL     init      0
garvR     init      0

gi_biexp  ftgen     0, 0, 16384, 21, 5, 1

; From Iain McCurdy's collection
          opcode    resony2, a, akkikooo
ain, kbf, kbw, inum0, ksep0, isepmode0, iscl, iskip xin
inum      =         inum0
ksep      =         ksep0
isepmode  =         isepmode0

; IF 'Octaves (Total)' MODE SELECTED...
          if isepmode==0 then
irescale  divz      inum, inum-1, 1  ; PREVENT ERROR IF NUMBER OF FILTERS = ZERO
ksep      =         ksep * irescale  ; RESCALE SEPARATION

; IF 'Hertz' MODE SELECTED...
          elseif isepmode==1 then
inum      =         inum + 1         ; AMEND QUIRK WHEREBY NUMBER RESONANCES PRODUCED IN THIS MODE WOULD ACTUALLY BE 1 FEWER THAN THE VALUE DEMANDED
ksep      =         inum             ; ksep IS NOT ESSESNTIAL IN THIS MODE, IT MERELY DOUBLES AS A BASE FREQUENCY CONTROL. THEREFORE SETTING IT TO NUMBER OF BANDS ENSURES THAT BASE FREQUENCY WILL ALWAYS BE DEFINED ACCURATELY BY kbf VALUE

; IF 'Octaves (Adjacent)' MODE SELECTED...
          elseif isepmode==2 then
irescale  divz      inum, inum-1, 1  ; PREVENT ERROR IF NUMBER OF FILTERS = ZERO
ksep      =         ksep * irescale  ; RESCALE SEPARATION
ksep      =         ksep * (inum-1)  ; RESCALE SEPARATION INTERVAL ACCORDING TO THE NUMBER OF FILTERS CHOSEN
isepmode  =         0                ; ESSENTIALLY WE ARE STILL USING MODE:0, JUST WITH THE ksep RESCALING OF THE PREVIOUS LINE ADDED

          endif

aout      resony    ain, kbf, kbw, inum, ksep, isepmode, iscl, iskip
          xout      aout
          endop

          opcode    bassUV, a, kkVVjoJ
kamp, kfrq, kbw0, ksep0, inum0, isub, kvco0 xin
kbw       =         kbw0
ksep      =         ksep0
inum      =         inum0
kvco      =         kvco0
ksep      limit     ksep, 0, 1
inum      =         ((inum == -1) ? 5 : inum)

kbw       =         (kbw < 0.05 ? 0.05 : kbw)

kvco      =         (kvco < 0 ? 0.2 : kvco)

kenv      =         kamp
asig1     pluck     kenv, kfrq, 32, gi_biexp, 4, 0, 2 - isub
asig2     vco2      kenv*kamp, kfrq, 12
asub      vco2      kenv*kamp, kfrq*0.5, 12
          if (isub == 1) then
asig2     ntrpol    asig2, asub, 0.8
          endif
krespit   expseg    3, abs(p3)*0.2, 0.5, abs(p3)*0.7, 0.2, abs(p3)*0.1, 0.21 ; 0.1
asig1     resony2   asig1, krespit*kfrq, (krespit * kfrq)*expcurve(kbw, 48), inum, (logcurve(ksep, 0.01))*20, 0, 0
asig1     tone      asig1, 3000
asig1     balance2  asig1, asig2
asig      ntrpol    asig1, asig2, kvco
aout      =         asig*0.8
          xout      aout
          endop

          instr     1
icps      =         cpsmidinn(p4)
iamp      =         p5 / 127 * 0.4
kbw       init      0.3              ; Bandwidth, 0.05 to 1
ksep      init      0.3              ; Spread of the filters, 0 to 1
kvco      init      0.2              ; Triangle, 0 to 1
ksend     init      0.15             ; Reverb, 0 to 1
kenv      linen     iamp, .02, p3, .08
kcps      init      icps
asig      bassUV    kenv, kcps, kbw, ksep, 5, 0, kvco
aL        =         asig
aR        =         asig
          outs      aL*6.1, aR*6.1
garvL     =         garvL + aL * ksend
garvR     =         garvR + aR * ksend
          endin

          instr     99               ; a hall for all the notes
aL, aR    reverbsc  garvL, garvR, 0.8, 9000
          outs      aL*6.1, aR*6.1
          clear     garvL, garvR
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0    0.4   36 90
i 1  0.5  0.2   36 75
i 1  0.75 0.2   48 85
i 1  1    0.4   36 80
i 1  1.5  0.4   39 100
i 1  2    0.4   31 90
i 1  2.5  0.4   36 75
i 1  3    0.4   43 85
i 1  3.5  0.9   34 80
i 1  4.5  0.4   36 100
i 1  5    0.2   48 90
i 1  5.25 0.4   36 75
i 1  5.75 0.4   39 85
i 1  6.25 0.4   41 80
i 1  6.75 0.4   43 100
i 1  7.25 3     36 90
i 99 0    12.75
e
</CsScore>
</CsoundSynthesizer>
