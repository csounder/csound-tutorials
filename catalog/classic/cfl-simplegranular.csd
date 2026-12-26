<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-simplegranular.csd: Simple Granular
; Joachim Heintz, Colman O'Reilly. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ; Simple Granular
; ; Adapted from the QuteCsound Example:
; ;  "SF Granular"
; ;  by Joachim Heintz
; ; And influenced by the examples of Ãyvind Brandtsegg
; ;    Adapted for CsoundForLive by Colman O'Reilly
; ;    www.csoundforlive.com
gkgrs1    init      100                   ; Grain size, 1 to 100
gkgrr1    init      200                   ; Grain rate, 0 to 200
gkspeed1  init      1                     ; Speed 1, -5 to 5

          turnon    1
gksamplepos init      0

giWin1    ftgen     762, 0, 4096, 20, 1, 1
giDisttab ftgen     0, 0, 32768, 7, 0, 32768, 1
giCosine  ftgen     0, 0, 8193, 9, 1, 1, 90
giPan     ftgen     0, 0, 32768, -21, 1
giWin1    ftgen     1, 0, 4096, 20, 1, 1
giWin2    ftgen     2, 0, 4096, 20, 2, 1
giWin3    ftgen     3, 0, 4096, 20, 3, 1
giWin4    ftgen     4, 0, 4096, 20, 4, 1
giWin5    ftgen     5, 0, 4096, 20, 5, 1
giWin6    ftgen     6, 0, 4096, 20, 6, 1
giWin7    ftgen     7, 0, 4096, 20, 7, 1, 6
giWin8    ftgen     8, 0, 4096, 20, 8, 1
giWin9    ftgen     9, 0, 4096, 20, 9, 1
          instr     1999                  ; the end
          event_i   "e", 0, 33
          endin

          instr     1

ktrig     metro     100
          if (ktrig == 1) then

kchange   init      0                     ; Change

          endif

kSwitch   changed   kchange
          if kSwitch == 1 then

          turnoff2  2, 0, 0
          endif

giWin1    ftgen     762, 0, 4096, 20, 1, 1
giDisttab ftgen     0, 0, 32768, 7, 0, 32768, 1
giCosine  ftgen     0, 0, 8193, 9, 1, 1, 90
giPan     ftgen     0, 0, 32768, -21, 1

giWin1    ftgen     1, 0, 4096, 20, 1, 1  ; Hamming
giWin2    ftgen     2, 0, 4096, 20, 2, 1  ; von Hann
giWin3    ftgen     3, 0, 4096, 20, 3, 1  ; Triangle (Bartlett)
giWin4    ftgen     4, 0, 4096, 20, 4, 1  ; Blackman (3-term)
giWin5    ftgen     5, 0, 4096, 20, 5, 1  ; Blackman-Harris (4-term)
giWin6    ftgen     6, 0, 4096, 20, 6, 1  ; Gauss
giWin7    ftgen     7, 0, 4096, 20, 7, 1, 6 ; Kaiser
giWin8    ftgen     8, 0, 4096, 20, 8, 1  ; Rectangle
giWin9    ftgen     9, 0, 4096, 20, 9, 1  ; Sync

          endin

; ; SoundFile Granular Synthesizer
          instr     2
gSfilename =         "fox.wav"
giFilep1  ftgen     401, 0, 0, -1, gSfilename, 0, 0, 1

kspeed1   =         gkspeed1
kgrr1     =         gkgrr1
kgrs1     =         gkgrs1

iwin      =         762
igksamplepos =         0
ifiltab   =         giWin1
kspeed    =         kspeed1
kgrainrate =         kgrr1
kgrainsize =         kgrs1
kcent     =         1
kgrainamp =         1
kdist     =         .5
kposrand  =         0
kcentrand =         0
kpan      =         1
icosintab =         giCosine
idisttab  =         giDisttab
iFile     =         giFilep1
kwaveform =         iFile
imax_grains =         200

; ; Unused Constants:
async     =         0
kenv2amt  =         1
ienv2tab  =         iwin
ienv_attack =         -1
ienv_decay =         -1
ksustain_amount =         0.5
ka_d_ratio =         0.5
igainmasks =         -1
ksweepshape =         0
iwavfreqstarttab =         -1
iwavfreqendtab =         -1
awavfm    =         0
ifmamptab =         -1
kfmenv    =         -1
icosine   =         giCosine
kTrainCps =         kgrainrate
knumpartials =         1
kchroma   =         1
krandommask =         0
iwaveamptab =         -1
kwavekey  =         1
kamp      =         .3
kcentrand rand      kcentrand
ichannelmasks =         giPan
arndpos   =         0
          tableiw   0, 0, giPan
          tableiw   32766, 1, giPan

ifilen    tableng   iFile
ifildur   filelen   gSfilename
iorig     =         1 / ifildur
kwavfreq  =         iorig * cent(kcentrand)
afilposphas phasor    kspeed / ifildur, igksamplepos
asamplepos =         afilposphas

agrL1, agrR1 partikkel kgrainrate, kdist, giDisttab, async, kenv2amt, ienv2tab, ienv_attack, ienv_decay, \
                      ksustain_amount, ka_d_ratio, kgrainsize, kamp, igainmasks, kwavfreq, ksweepshape, \
                      iwavfreqstarttab, iwavfreqendtab, awavfm, ifmamptab, kfmenv, icosine, kTrainCps, knumpartials, \
                      kchroma, ichannelmasks, krandommask, kwaveform, kwaveform, kwaveform, kwaveform, iwaveamptab, \
                      asamplepos, asamplepos, asamplepos, asamplepos, kwavekey, kwavekey, kwavekey, kwavekey, \
                      imax_grains
          outs      agrL1*.44, agrR1*.44
          endin

          instr     3
          turnoff2  2, 0, 0
gSfilename =         "fox.wav"
          endin
</CsInstruments>
<CsScore>
i 1999 0 33  ; stops after 33 seconds
i 2    0 30
</CsScore>
</CsoundSynthesizer>
