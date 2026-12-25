<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; knk-wooden-bass.csd: Wooden Bass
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

          opcode    rescalek, k, kkkkk
kval, koldmin, koldmax, knewmin, knewmax xin

koldrange =         koldmax - koldmin
knewrange =         knewmax - knewmin
koldsize  =         kval - koldmin

          xout      (knewrange / koldrange) * koldsize + knewmin
          endop

          opcode    curvek, k, kk
kval, kpower0 xin
kpower    =         kpower0

          if (kpower == 1) then
kpower    =         1
          elseif (kpower == 0.5) then
kpower    =         1
          elseif kpower > 0.5 then
kpower    =         rescalek(kpower, 0.5, 1.0, 1, 3.5)
          else
kpower    =         kpower * 2
          endif

kresult   pow       kval, kpower

          xout      kresult
          endop

; Linek written by Joachim Heintz in old CS UDO database
          opcode    Linek, kk, kkkk
; performs a linear interpolation from kthis to knext in ktim whenever ktrig is 1
kthis, knext, ktim, ktrig xin
kstat     init      0                     ; status at the begin
kfin      init      0
knprd     =         round(ktim*kr)        ; number of k-cycles for ktim
ktimek    timek
          if ktrig == 1 then              ; freeze values
kthistim  =         ktimek
kstrt     =         kthis
kend      =         knext
kstat     =         1
          endif
          if kstat == 0 then
kval      =         kthis
          elseif kstat == 1 then
kcount    =         ktimek-kthistim       ; number of k-cycles in the time needed
kinc      =         (kend-kstrt) / knprd  ; increment
kval      =         kstrt + kcount * kinc
          if ktimek == kthistim+knprd then ; if target reached
kfin      =         1                     ; tell it
kstat     =         2                     ; set status
          else
kfin      =         0
          endif
          elseif kstat == 2 then
kval      =         kval                  ; stay at kval if no new trigger
kfin      =         0
          endif
          xout      kval, kfin            ; value and 1 if target reached
          endop

          opcode    basswood, a, kkoo
          setksmps  1
kamp, kfrq, itone, idistort0 xin
idistort  =         idistort0
idistort  =         limit:i(1 - idistort, 0.01, 1)
kh        =         0.03 * (sqrt(A4) / sqrt( kfrq*2 ) )

kfilt     =         kfrq * curvek(1/sqrt(kfrq), 0.8) * (1+itone) * 700

asig      pinker
asig      butlp     asig, kfilt
asig      butlp     asig, kfilt*1
asig      butlp     asig, kfilt*1.665
asig      butlp     asig, kfilt*3

ktrig     init      1
kenv, kfin Linek     1, 0, kh, ktrig
ktrig     =         0

aout      streson   asig*kenv, kfrq/2, 0.996
aout1     streson   asig*kenv, kfrq, 0.9997
aout2     streson   asig*kenv, kfrq * 1.003, 0.9997
aout3     streson   asig*kenv, kfrq * 2.005, 0.996
aout4     streson   asig*kenv, kfrq * 2.007, 0.997
aout5     streson   asig*kenv, kfrq * 2 ^ (9/8), 0.953

aout      sum       aout*1, aout1*1.3, aout2, aout3, aout4, aout5

aout      *=        (kamp/sqrt(kfrq)) * 10
aout      butterhp  aout, 15

aout      =         aout
aout      =         aout * 0.776

          if (idistort < 1) then
aout      pdclip    aout, (1 - idistort), 0, 1, 0.7
aout      *=        limit:i(rescale:i((1 - idistort), 0, 1, 2, 0.4), 0, 1.1)
          endif

aout      *=        limit:i(rescale:i(itone, 0, 5, 1, 0.7), 0.7, 1.1)
aout      clip      aout, 0, 0.9, 0.8

aout      *=        kamp
          xout      aout
          endop

          instr     1
icps      =         cpsmidinn(p4)
iamp      =         p5 / 127 * 0.4

ksend     init      0.15                  ; Reverb, 0 to 1
kenv      linen     iamp, .02, p3, .08
kcps      init      icps
asig      basswood  kenv*2, kcps, 3, 0
aL        =         asig
aR        =         asig
          outs      aL, aR
garvL     =         garvL + aL * ksend
garvR     =         garvR + aR * ksend
          endin

          instr     99                    ; a hall for all the notes
aL, aR    reverbsc  garvL, garvR, 0.8, 9000
          outs      aL, aR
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
