<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-warp4live.csd: Warp4Live
; Unknown author. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

giwarp    ftgen     1000, 0, 32768, -7, 0, 32768, 49152 ; bin n moves to bin 1.5n

          opcode    warp, 0, iiiiiii

inumbins, iampin, iampout, iwarp, ifreqout, ifreqin, icount xin

; make sure we start with an empty table
iclear    ftgen     0, 0, inumbins, -2, 0

          tablecopy iampout, iclear
          tablecopy ifreqout, ifreqin
          tablecopy icount, iclear

kindex    =         0

loop:

kwarp     tab       kindex, iwarp
kwarp     =         round(kwarp)
kAmp      tab       kindex, iampin

kFreq     tab       kindex, ifreqin

kAmpTest  tab       kwarp, iampout
ktest     tab       kwarp, icount
          tablew    1/(ktest+1), kwarp, icount

kAmpAdd   =         kAmpTest

          if (ktest = 0) then
          tablew    kFreq, kwarp, ifreqout
          tablew    kAmp, kwarp, iampout
          elseif (kAmp>kAmpTest) then
          tablew    kFreq, kwarp, ifreqout
          tablew    kAmp+kAmpAdd, kwarp, iampout
          else
          tablew    kAmp+kAmpAdd, kwarp, iampout
          endif

kindex    =         kindex + 1

          if (kindex < inumbins) kgoto loop

          vmultv    iampout, icount, inumbins

          endop

          instr     1

iCount1   ftgen     0, 0, 32768, 2, 0
iampin    ftgen     0, 0, 32768, 2, 0
iampout   ftgen     0, 0, 32768, 2, 0
ifreqin   ftgen     0, 0, 32768, 2, 0
ifreqout  ftgen     0, 0, 32768, 2, 0

iCount2   ftgen     0, 0, 32768, 2, 0
iampin2   ftgen     0, 0, 32768, 2, 0
iampout2  ftgen     0, 0, 32768, 2, 0
ifreqin2  ftgen     0, 0, 32768, 2, 0
ifreqout2 ftgen     0, 0, 32768, 2, 0

kfftsize  init      2048
kol       init      2
kwindmult init      2
kwindtype init      1

kfftsize  init      2048                ; fftsize
kol       init      2                   ; ol
kwindmult init      2                   ; window
kwindtype init      0                   ; windtype

ktrig     changed   kfftsize, kol, kwindmult, kwindtype
          if ktrig = 1 then
          reinit    pass
          endif

pass:

ifftsize  =         i(kfftsize)
iol       =         i(kol)
iNumBins  =         ifftsize/2 + 1
ihop      =         ifftsize/iol
iwindow   =         ifftsize*i(kwindmult)
iwindtype =         i(kwindtype)

          if (ihop >= ifftsize) then
ihop      =         ihop / 2
          endif

          if (ihop < 16) then
ihop      =         16
          endif

kdry      =         0                   ; chnget "dry"
; kdry port kdry, 0.01
kwet      =         1                   ; chnget "wet"
; kwet port kwet, 0.01
ain1      diskin2   "fox.wav", 1, 0, 1  ; the live input
ain2      =         ain1
; ain1 diskin2 "/Applications/Max5/examples/sounds/cherokee.aif", 1, 0, 1

klock     init      0                   ; lock
kfreez    init      0                   ; freez
          denorm    ain1
          denorm    ain2

fsig1     pvsanal   ain1, ifftsize, ihop, iwindow, iwindtype
fsig2     pvsanal   ain2, ifftsize, ihop, iwindow, iwindtype

fsigfreez pvsfreeze fsig1, kfreez, kfreez
fsigfreez2 pvsfreeze fsig2, kfreez, kfreez

idel      =         iwindow/sr
aout3     delay     ain1, idel
aout4     delay     ain2, idel

; export fsig to tables
kflag     pvsftw    fsigfreez, iampin, ifreqin
          if (kflag > 0) then           ; only proc when frame is ready

; warp
          warp      iNumBins, iampin, iampout, giwarp, ifreqout, ifreqin, iCount1

; read modified data back to fsrc
          pvsftr    fsigfreez, iampout, ifreqout

          endif

; export fsig to tables
kflag     pvsftw    fsigfreez2, iampin2, ifreqin2
          if (kflag > 0) then           ; only proc when frame is ready

; warp
          warp      iNumBins, iampin2, iampout2, giwarp, ifreqout2, ifreqin2, iCount2

; read modified data back to fsrc
          pvsftr    fsigfreez2, iampout2, ifreqout2

          endif

aout1     pvsynth   fsigfreez
aout2     pvsynth   fsigfreez2

          outs      (aout1*kwet)+(aout3*kdry), (aout2*kwet)+(aout4*kdry)
          endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
