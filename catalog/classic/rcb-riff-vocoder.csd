<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rcb-riff-vocoder.csd: Riffs from Backward Speech
; Unknown author. From The Csound Catalog: Processing Studies. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

gacmb     init      0
garvb     init      0

          instr     1

idur      =         p3
itimpct   =         p4
ipan      =         p5

ktimpnt   line      0, idur, itimpct*50.01
ktimpntr  line      itimpct*50.01, idur, .01

          pvbufread ktimpntr, "hamlet.pvc"
ap        pvcross   ktimpnt, 1, "hamlet.pvc", 1, 0

kampenv   linseg    0, idur*.1, 1, idur*.8, 1, idur*.1, 0

          outs      ((ap*kampenv)*ipan)/36, ((ap*kampenv)*(1-ipan))/36
gacmb     =         gacmb + ap*.6
          endin

          instr     11
ibinp     =         p4
igain     =         p5

ktimpnt   line      4, p3, 5.32
klin      expseg    5, p3*.2, 18, p3*.4, 8, p3*.2, 12, p3*.2, 2

start:
krnd      rand      .2
irnd      =         .2+i(krnd)
igap      =         irnd

; ibin     = irnd*10 - ibinp
ibin      =         i(klin) + irnd*10
          timout    0, igap, contin
          reinit    start

contin:

kfreq, kamp pvread    ktimpnt, "hamlet.pvc", ibin

asig      oscil     kamp*1500, kfreq, 1
kenv      linseg    0, .002, 1, igap-.004, 1, .002, 0

          outs      (asig*kenv*igain)/36, (asig*kenv*igain)/36
          endin

          instr     198
idur      =         p3
itime     =         p4
iloop     =         p5

kenv      linen     1, .01, idur, .01
acomb     comb      gacmb, itime, iloop, 0
          outs      ((acomb*kenv)*.2)/36, ((acomb*kenv)*.8)/36
gacmb     =         0
          endin

          instr     199
idur      =         p3
itime     =         p4

kenv      linseg    0, 2.5, 1, idur, .01
arev      nreverb   garvb, itime, .2
          outs      ((arev*kenv)*.4)/36, ((arev*kenv)*.6)/36
garvb     =         0
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1

i 198 0 40 5 5
; instr start dur timpct ipan
i 1     0     25  1      .9
i .     +     15  .      .

; instr start dur  bin gain
i 11    0     25   2   .1
i .     12.5  12.5 1   .2
i .     25    15   0   .2
i .     37.5  2.5  1   .1
</CsScore>
</CsoundSynthesizer>
