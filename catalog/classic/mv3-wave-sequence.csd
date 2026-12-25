<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-wave-sequence.csd: Wave Sequence
; Steven Yi. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

ga_bluemix_1_0 init      0
ga_bluemix_1_1 init      0
ga_bluesub_Master_0 init      0
ga_bluesub_Master_1 init      0

gk_blue_auto0 init      120
gk_blue_auto1 init      0.3799999952
gk_blue_auto2 init      0
gk_blue_auto3 init      0
gk_blue_auto4 init      0.3684435785
gk_blue_auto5 init      0.0944136456
gk_blue_auto6 init      0.9395112991
gk_blue_auto7 init      0

          opcode    waveseq_preposc, kkkkkk, iKKK

iwaveseqtab, koscTableStart, kdurUnit, kosc2fadenum xin

kosc1table table     koscTableStart, iwaveseqtab
kosc1table_sr table     koscTableStart + 1, iwaveseqtab
kosc1amp  table     koscTableStart + 2, iwaveseqtab
kosc1fadenum table     koscTableStart + 4, iwaveseqtab
kosc1repeat table     koscTableStart + 5, iwaveseqtab

kosc1repeat =         kosc2fadenum + kosc1repeat
kosc1fadeStart =         kosc1repeat - kosc1fadenum

kosc1repeat =         int(kosc1repeat * kdurUnit)
kosc1fadeStart =         int(kosc1fadeStart * kdurUnit)

          xout      kosc1table, kosc1table_sr, kosc1amp, kosc1fadenum, kosc1repeat, kosc1fadeStart

          endop
          opcode    waveseq, a, KiO

kfreq, iwaveseqtab, ktempo xin

          setksmps  1

iSubTableSize init      6
ioscTableStart init      5
inumwaves table     0, iwaveseqtab

iplaymode table     1, iwaveseqtab
kplayincr init      1

istartwave table     2, iwaveseqtab
iloopstart table     3, iwaveseqtab
iloopend  table     4, iwaveseqtab

kwaveindex init      istartwave
kxfade    init      0

kosc1active init      1
kosc1table init      0
kosc1amp  init      1
kosc1table_sr init      0
kosc1index init      0
kosc1kcnt init      0
kosc1repeat init      0
kosc1fadenum init      0
kosc1fadeStart init      0

kosc2active init      0
kosc2table init      0
kosc2amp  init      1
kosc2table_sr init      0
kosc2index init      0
kosc2kcnt init      0
kosc2repeat init      0
kosc2fadenum init      0
kosc2fadeStart init      0

kfadeval  init      0

kfirstwave init      1

aout      init      0

          if(ktempo > 0) then

kdurUnit  =         ((60 / ktempo) / 24) * kr
          else
kdurUnit  =         .024 * kr
          endif

          if(kfirstwave == 1) then

kosc1table, kosc1table_sr, kosc1amp, kosc1fadenum, kosc1repeat, kosc1fadeStart waveseq_preposc iwaveseqtab, \
                      ioscTableStart + (istartwave * iSubTableSize), kdurUnit, 0

kfirstwave =         0
          else
aout      init      0
          endif

kincr     =         kfreq * (1 / sr)

; kcount = 0

; until(kcount >= ksmps) do

          if(kosc1active == 1) then

kosc1kcnt =         kosc1kcnt + 1

          if(kosc1table_sr == 0) then

a1        tablexkt  kosc1index, kosc1table, 0, 4, 1, 0, 1

kosc1index =         kosc1index + kincr

          if(kosc1index > 1.0) then
kosc1index =         kosc1index - 1.0
          endif
          else
          if(kosc1table_sr > 0) then

a1        tablexkt  kosc1index, kosc1table, 0, 4, 0, 0, 0
          else
a1        tablexkt  kosc1index, kosc1table, 0, 4, 0, 0, 1
          endif

kosc1index =         kosc1index + (abs(kosc1table_sr) / sr )

          endif

          if(kosc1kcnt == kosc1fadeStart) then

kosc2active =         1
kosc2kcnt =         0

kwaveindex =         kwaveindex + kplayincr

          if(kwaveindex > iloopend) then
          if(iplaymode == 1) then
kplayincr =         -1
kwaveindex =         kwaveindex - 2
          else
kwaveindex =         iloopstart
          endif
          elseif(kwaveindex < iloopstart) then
kplayincr =         1
kwaveindex =         iloopstart + 1
          endif

ktabStart =         iSubTableSize * kwaveindex + ioscTableStart

kosc2table, kosc2table_sr, kosc2amp, kosc2fadenum, kosc2repeat, kosc2fadeStart waveseq_preposc iwaveseqtab, ktabStart, kdurUnit, kosc1fadenum
kosc2index =         0
          endif

          if(kosc1kcnt >= kosc1fadeStart) then
kfadeval  =         (kosc1kcnt - kosc1fadeStart) / (kosc1fadenum * kdurUnit)
          endif

          if(kosc1kcnt >= kosc1repeat) then
kosc1active =         0
kfadeval  =         1
          endif

          else
a1        =         0
          endif

          if(kosc2active == 1) then

          if(kosc2table_sr == 0) then

a2        tablexkt  kosc2index, kosc2table, 0, 4, 1, 0, 1
kosc2index =         kosc2index + kincr

          if(kosc2index > 1.0) then
kosc2index =         kosc2index - 1.0
          endif
          else
          if(kosc2table_sr > 0) then
a2        tablexkt  kosc2index, kosc2table, 0, 4, 0, 0, 0
          else
a2        tablexkt  kosc2index, kosc2table, 0, 4, 0, 0, 1
          endif

kosc2index =         kosc2index + ksmps * (abs(kosc2table_sr) / sr )
          endif

kosc2kcnt =         kosc2kcnt + 1

          if(kosc2kcnt == kosc2fadeStart) then

kosc1active =         1
kosc1kcnt =         0

kwaveindex =         kwaveindex + kplayincr

          if(kwaveindex > iloopend) then
          if(iplaymode == 1) then
kplayincr =         -1
kwaveindex =         kwaveindex - 2
          else
kwaveindex =         iloopstart
          endif
          elseif(kwaveindex < iloopstart) then
kplayincr =         1
kwaveindex =         iloopstart + 1
          endif

ktabStart =         iSubTableSize * kwaveindex + ioscTableStart

kosc1table, kosc1table_sr, kosc1amp, kosc1fadenum, kosc1repeat, kosc1fadeStart waveseq_preposc iwaveseqtab, ktabStart, kdurUnit, kosc2fadenum
kosc1index =         0
          endif

          if(kosc2kcnt >= kosc2fadeStart) then
kfadeval  =         1 - ((kosc2kcnt - kosc2fadeStart) / (kosc2fadenum * kdurUnit))
          endif

          if(kosc2kcnt >= kosc2repeat) then
kosc2active =         0
kfadeval  =         0
          endif

          else

a2        =         0
          endif

aout      sum       a1 * kosc1amp * (1 - kfadeval), a2 * kosc2amp * kfadeval

          xout      aout

          endop
          opcode    blueEffect0, aa, aa

ain1, ain2 xin
isin      ftgentmp  0, 0, 65537, 10, 1

ilevl     =         0.3    ; Output level
idelay    =         0.01   ; Delay in ms
idpth     =         0.002  ; Depth in ms
imax      =         0.25   ; Maximum LFO rate
imin      =         0.5    ; Minimum LFO rate
iwave     =         isin   ; LFO waveform

kwet      =         gk_blue_auto1

ain       =         ain1 + ain2 * .5

ain       =         ain * ilevl
i01       =         rnd(imax)
i02       =         rnd(imax)
i03       =         rnd(imax)
i04       =         rnd(imax)
i05       =         rnd(imax)
i06       =         rnd(imax)
i07       =         rnd(imax)
i08       =         rnd(imax)
i09       =         rnd(imax)
i10       =         rnd(imax)
i11       =         rnd(imax)
i12       =         rnd(imax)
alfo01    oscil     idpth, i01 + imin, iwave
alfo02    oscil     idpth, i02 + imin, iwave, .08
alfo03    oscil     idpth, i03 + imin, iwave, .17
alfo04    oscil     idpth, i04 + imin, iwave, .25
alfo05    oscil     idpth, i05 + imin, iwave, .33
alfo06    oscil     idpth, i06 + imin, iwave, .42
alfo07    oscil     idpth, i07 + imin, iwave, .50
alfo08    oscil     idpth, i08 + imin, iwave, .58
alfo09    oscil     idpth, i09 + imin, iwave, .67
alfo10    oscil     idpth, i10 + imin, iwave, .75
alfo11    oscil     idpth, i11 + imin, iwave, .83
alfo12    oscil     idpth, i12 + imin, iwave, .92
atemp     delayr    idelay + idpth +.1
a01       deltapi   idelay + alfo01
a02       deltapi   idelay + alfo02
a03       deltapi   idelay + alfo03
a04       deltapi   idelay + alfo04
a05       deltapi   idelay + alfo05
a06       deltapi   idelay + alfo06
a07       deltapi   idelay + alfo07
a08       deltapi   idelay + alfo08
a09       deltapi   idelay + alfo09
a10       deltapi   idelay + alfo10
a11       deltapi   idelay + alfo11
a12       deltapi   idelay + alfo12
          delayw    ain
achorusl  sum       a01, a02, a03, a04, a05, a06
achorusr  sum       a07, a08, a09, a10, a11, a12

aout1     =         ain1 * (1-kwet) + achorusl * kwet
aout2     =         ain2 * (1-kwet) + achorusr * kwet

          xout      aout1, aout2

          endop
          opcode    blueEffect1, aa, aa

ain1, ain2 xin
arev1, arev2 freeverb  ain1, ain2, gk_blue_auto6, gk_blue_auto4, sr, 1
aout1     =         (arev1*gk_blue_auto5)+(ain1*(1-gk_blue_auto5))
aout2     =         (arev2*gk_blue_auto5)+(ain2*(1-gk_blue_auto5))

          xout      aout1, aout2

          endop

          instr     1      ; WaveSeq
; num waves, forwards = 0 or b/f = 1, startWave, loop start, loop end

; xfade (amount of overlap between end of this step and next), waveDuration

ixfade    =         4
iwavedur  =         12

; itab1 ftgenonce 0, 0, 65536, 10, 1, 0, .5, 0, .25, .1, .0625
; itab2 ftgenonce 0, 0, 65536, 10, 1, .5, .25, .125, .0625
; itab3 ftgenonce 0, 0, 65536, 10, 1, 0, .5, 0, .125
; iwaveseqtab ftgenonce 0, 0, -32, -2, 3, 1, 0, 2,  ; itab1, 65536,0, 1, 1, ixfade, iwavedur,  ; itab2, 65536, .9, 1, ixfade, iwavedur,  ; itab3, 65536, .8, 1, ixfade, iwavedur

itab0     ftgenonce 0, 0, 65536, 10, 1, 0, .5, 0, .25, 0.05, .025, .01
itab1     ftgenonce 0, 0, 65536, 10, 1, .5, .25, .125, .0625
itab2     ftgenonce 0, 0, 65536, 10, 1, .4, .2, .1, .05
itab3     ftgenonce 0, 0, 65536, 10, 1, .3, .15, .075, .0375
itab_bass ftgenonce 0, 0, -9512, 1, "BDRUM11.WAV", 0, 0, 0
itab_tom  ftgenonce 0, 0, -17600, 1, "TOM5.WAV", 0, 0, 0
itab_snare ftgenonce 0, 0, -10947, 1, "SNARE11.WAV", 0, 0, 0

iwaveseqtab ftgenonce 0, 0, -32, -2, 4, 1, 0, 1, 3, itab0, 0, 1, 1, 6, 12, itab1, 0, 1, 1, ixfade, iwavedur, itab2, 0, \
                      .9, 1, ixfade, iwavedur, itab3, 0, .8, 1, ixfade, iwavedur

; iwaveseqtab ftgenonce 0, 0, -32, -2, 3, 1, 0, 0, 2,  ; itab_bass, ftsr(itab_bass), 1, 1, ixfade, iwavedur,  ; itab_tom, ftsr(itab_tom), 2, 1, ixfade, iwavedur,  ; itab_snare, ftsr(itab_snare), 2, 1, ixfade, iwavedur

ipch      cps2pch   p4, 12
iamp      =         ampdbfs(p5)

kenv      linsegr   0, .05, 1, .05, .9, .4, 0

aout      waveseq   ipch, iwaveseqtab, gk_blue_auto0

aout      =         aout * kenv * iamp

aout      limit     aout, -1, 1

ga_bluemix_1_0 =         ga_bluemix_1_0 +  aout
ga_bluemix_1_1 =         ga_bluemix_1_1 +  aout

          endin

          instr     2      ; Blue Mixer Instrument
ga_bluemix_1_0, ga_bluemix_1_1 blueEffect0 ga_bluemix_1_0, ga_bluemix_1_1
ktempdb   =         ampdb(gk_blue_auto2)
ga_bluemix_1_0 =         ga_bluemix_1_0 * ktempdb
ga_bluemix_1_1 =         ga_bluemix_1_1 * ktempdb
ga_bluesub_Master_0 sum       ga_bluesub_Master_0, ga_bluemix_1_0
ga_bluesub_Master_1 sum       ga_bluesub_Master_1, ga_bluemix_1_1
ga_bluesub_Master_0, ga_bluesub_Master_1 blueEffect1 ga_bluesub_Master_0, ga_bluesub_Master_1
ktempdb   =         ampdb(gk_blue_auto7)
ga_bluesub_Master_0 =         ga_bluesub_Master_0 * ktempdb
ga_bluesub_Master_1 =         ga_bluesub_Master_1 * ktempdb
          outc      ga_bluesub_Master_0, ga_bluesub_Master_1
ga_bluemix_1_0 =         0
ga_bluemix_1_1 =         0
ga_bluesub_Master_0 =         0
ga_bluesub_Master_1 =         0

          endin
</CsInstruments>
<CsScore>
t 0 120.0

i 1 0.0 8  8.00 -12
i 2 0   11
e
</CsScore>
</CsoundSynthesizer>
