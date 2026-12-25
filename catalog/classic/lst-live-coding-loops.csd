<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; lst-live-coding-loops.csd: Live Coding with Metronomes
; Hlöðver Sigurðsson. From The Csound Catalog: Last Finds. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giSine    ftgen     1, 0, 2^10, 10, 1
giCos     ftgen     0, 0, 2^10, 11, 1

          opcode    perc_set, a, kS
; Very primitive percussion instruments
; Made by Hlödver Sigurdsson
kampDb, Sval xin
kamp      =         ampdb(kampDb)
          if (strcmpk(Sval, "hihat") == 0 ) then
aenv      expon     1, 0.125, 0.005
arand     dust      kamp, 10000
aut       =         aenv*arand
          elseif (strcmpk(Sval, "kick") == 0 ) then
k1        expon     90, p3, 20
kenv      expon     0.7, p3/2, 0.03
kamp1     =         kenv*kamp
a1        oscil     kamp1, k1, giCos
          outs      a1, a1
          elseif (strcmpk(Sval, "snare") == 0 ) then
kenv1     expon     1, 0.25, .001
kamp1     =         kamp*kenv1
a1        oscil     kamp1, 240, giCos
kamp      expon     0.5, 0.2, 0.1
kamp      =         kamp*kamp
arand     dust2     kamp, 10000
          outs      a1*0.5+(arand*0.2), a1*0.5+(arand*.2)
          elseif (strcmpk(Sval, "snare1") == 0 ) then
kenv1     expon     1, 0.25, .001
kamp1     =         kamp*kenv1
a1        oscil     kamp1, 100, giCos
kamp      expon     0.5, 0.2, 0.1
kamp      =         kamp*kamp
arand     dust2     kamp, 10000
          outs      a1*0.7+(arand*0.2), a1*0.7+(arand*.2)
          elseif (strcmpk(Sval, "Snare2") == 0 ) then
kenv1     expon     1, 0.25, .001
kamp1     =         kamp*kenv1
a1        oscil     kamp1, 180, giCos
kamp      expon     0.5, 0.2, 0.1
kamp      =         kamp*kamp
arand     dust2     kamp, 10000
          outs      a1+(arand*0.2), a1+(arand*.2)
          elseif (strcmpk(Sval, "snare3") == 0 ) then
kenv1     expon     1, 0.25, .001
kamp1     =         kamp*kenv1
a1        oscil     kamp1, 70, giCos
kamp      expon     0.5, 0.2, 0.1
kamp      =         kamp*kamp
arand     dust2     kamp, 10000
          outs      a1*0.7+(arand*0.2), a1*0.7+(arand*.2)
          endif
          xout      aut
          endop

giSaw     ftgen     0, 0, 2^10, 10, 1, 1/2, 1/3, 1/4, 1/5, 1/6, 1/7, 1/8, 1/9

          opcode    declick, a, a
ain       xin
          if p3 < 0.2 then
aenv      linseg    0, 0.001, 1, p3 - 0.01, 1, 0.008, 0, 0.01, 0
          else
aenv      linseg    0, 0.02, 1, p3 - 0.05, 1, 0.02, 0, 0.01, 0
          endif
          xout      ain * aenv                                  ; apply envelope and write output
          endop

          opcode    phmod, a, ii
; Simple phase modulator
; Hlödver Sigurdsson
iamp0, ifreq xin
iamp      =         iamp0
iamp      =         ampdb(iamp)
aut1      phasor    ifreq
kline     line      ifreq, 0.1, ifreq*2
kline2    line      ifreq*4, 0.1, ifreq
aut2      phasor    ifreq*1.5
aut3      =         aut2*aut2*aut1
aut4      =         aut2*aut3
aut5      declick   aut4*iamp
          xout      aut5/2
          endop

          opcode    sawtooth, a, ii
iamp0, ifreq xin
iamp      =         iamp0
iamp      =         ampdb(iamp)
aut       oscil     iamp, ifreq, giSaw
ares      reson     aut, ifreq/2, ifreq/3.5
asum      sum       aut, ares
aut2      declick   asum/2
          xout      aut
          endop

          opcode    sweet, a, ii
iamp0, ifreq xin
iamp      =         iamp0
iamp      =         ampdb(iamp)
kAmpEnv   adsr      0.2, 0.01, 1, 2
kFreEnv   adsr      0.4, 1.2, 0.7, 2
aSaw1     vco2      iamp, ifreq, 4, 0.5
aSaw2     vco2      iamp, ifreq*1.005, 4, 0.5
aFilt     butlp     (aSaw1+aSaw2), kFreEnv*800+600
adecl     linseg    0, 0.02, 1, p3 - 0.05, 1, 0.02, 0, 0.01, 0
aOut      =         aFilt*kAmpEnv
aOut      =         aOut*adecl
          xout      aOut*adecl
          endop

giIndex   init      0                                           ; despite being called index, it is actually a counter.

          instr     1
giIndex   +=        1
iPattern1[] fillarray 1/2, 1/4, 1/6, 1                          ; play around with these values
iPattern2[] fillarray 1, 1, 1/4, 1
iPattern3[] fillarray 1/4, 1/2, 1/4, 1/2
iFreqs[]  fillarray 195, 120, 190, 100

kMetro1   metro     1/iPattern1[giIndex % lenarray(iPattern1)]  ; Leave these as it is,
kMetro2   metro     1/iPattern2[giIndex % lenarray(iPattern2)]  ; but make sure that the
kMetro3   metro     1/iPattern3[giIndex % lenarray(iPattern3)]  ; idea of modulo '%' is
kMetro4   metro     1/iPattern1[int(rnd(lenarray(iPattern1)))]  ; firmly understood.

          schedkwhen kMetro1, 0, 0, "hihat", 0, 0.1             ; play around with p2 and p3 fields
          schedkwhen kMetro2, 0, 0, "kick", 0, 0.2
          schedkwhen kMetro3, 0, 0, "snare", 1/2, 0.2
          schedkwhen kMetro4, 0, 0, "synth", 0, 0.1, iFreqs[giIndex % lenarray(iFreqs)]
          endin

          instr     hihat
aout      perc_set  -22, "hihat"                                ; in the perc_set opcode there is defined "hihat"
          outs      aout, aout                                  ; but it should not be confused with the instrument
          endin                                                 ; definition of hihat, same goes for kick and snare.

          instr     kick
aout      perc_set  -13, "kick"
          outs      aout, aout
          endin

          instr     snare
; aout perc_set -13, "snare"  ;uncomment and comment snare3 and evaluate.
aout      perc_set  -13, "snare3"
          outs      aout, aout
          endin

          instr     synth
; aout phmod -20, p4       ;uncomment and comment sawtooth and evaluate.
aout      sawtooth  -24, p4
; aout moogvcf2 aout, 300, 0.9  ;adding filters live can be effective.
          outs      aout, aout
          endin
</CsInstruments>
<CsScore>
i 1 0 24
e
</CsScore>
</CsoundSynthesizer>
