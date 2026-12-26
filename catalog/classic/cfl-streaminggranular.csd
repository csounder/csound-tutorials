<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-streaminggranular.csd: Streaming Granular
; Joachim Heintz, Colman O'Reilly. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ;  StreamingGranular
; ; Adapted from the QuteCsound Example:
; ;  "Live Granular" by Joachim Heintz
; ;  joachimheintz.de
; ; Adapted for CsoundForLive by Colman O'Reilly
; ;  www.csoundforlive.com

gkgrainrate init      66                  ; Grain: Rate, 1 to 200
gkcent    init      0                     ; Pitch: Shift, -1200 to 1200
gkgrainamp init      1                    ; Output gain, 0.001 to 4
gkdist    init      0.5                   ; Grain: Distribution, 0 to 1
gkposrand init      984                   ; Position random, 0 to 5000
gkcentrand init      31                   ; Pitch: Random, 0 to 999
          seed      0

giWin1    ftgen     1, 0, 4096, 20, 1, 1  ; Hamming
giWin2    ftgen     2, 0, 4096, 20, 2, 1  ; von Hann
giWin3    ftgen     3, 0, 4096, 20, 3, 1  ; Triangle (Bartlett)
giWin4    ftgen     4, 0, 4096, 20, 4, 1  ; Blackman (3-term)
giWin5    ftgen     5, 0, 4096, 20, 5, 1  ; Blackman-Harris (4-term)
giWin6    ftgen     6, 0, 4096, 20, 6, 1  ; Gauss
giWin7    ftgen     7, 0, 4096, 20, 7, 1, 6 ; Kaiser
giWin8    ftgen     8, 0, 4096, 20, 8, 1  ; Rectangle
giWin9    ftgen     9, 0, 4096, 20, 9, 1  ; Sync
giLiveBuf ftgen     0, 0, 16384, 2, 0
giDisttab ftgen     0, 0, 32768, 7, 0, 32768, 1
giCosine  ftgen     0, 0, 8193, 9, 1, 1, 90
giMaxGrLen =         0.1

          opcode    PartikkelSimpB, a, iakkkkkkkiii
ifiltab, apnter, kgrainamp, kgrainrate, kgrainsize, kdist, kcent, kposrand, kcentrand, icosintab, idisttab, iwin xin
kamp      =         kgrainamp * 0dbfs
kcentrand rand      kcentrand
iorig     =         1 / (ftlen(ifiltab)/sr)
kwavfreq  =         iorig * cent(kcent + kcentrand)
kposrand  =         (kposrand/1000) * (sr/ftlen(ifiltab))
arndpos   linrand   kposrand
asamplepos =         apnter + arndpos
imax_grains =         1000
async     =         0
awavfm    =         0
aout      partikkel kgrainrate, kdist, idisttab, async, 1, iwin, -1, -1, 0, 0, kgrainsize, kamp, -1, kwavfreq, 0, -1, \
                      -1, awavfm, -1, -1, icosintab, kgrainrate, 1, 1, -1, 0, ifiltab, ifiltab, ifiltab, ifiltab, -1, \
                      asamplepos, asamplepos, asamplepos, asamplepos, 1, 1, 1, 1, imax_grains
          xout      aout
          endop

          instr     1
aL        diskin2   "fox.wav", 1, 0, 1    ; the live input
aR        =         aL
aLiveInPre =         (aL + aR)*.5

kLiveInGain init      0.9                 ; Input gain, 0.001 to 4
aLiveInPost =         aLiveInPre * kLiveInGain
iphasfreq =         1 / (ftlen(giLiveBuf) / sr)
kfreeze   init      0                     ; Freeze, 0 to 1
kphasfreq =         (kfreeze == 1 ? 0 : iphasfreq)
awritpnt  phasor    kphasfreq
          tablew    aLiveInPost, awritpnt, giLiveBuf, 1, 0, 1
          event_i   "i", 2, giMaxGrLen, -1, iphasfreq
gkTrigDisp metro     10
gkdbrange =         50

kgrainsize init      59                   ; Grain: Size, 0.001 to 100
kgrainfine init      1                    ; Grain: Fine, 0.01 to 1
gkgrainsize =         kgrainsize * kgrainfine

kwinshape init      0                     ; Grain: Window, 0 to 8
          event_i   "i", 10, 0, -1, i(kwinshape)+1
kchanged  changed   kwinshape
          if kchanged == 1 then
          event     "i", -10, 0, -1
          event     "i", 10, 0, -1, kwinshape+1
          endif
          endin

          instr     2
iphasfreq =         p4
kfreeze   init      0                     ; Freeze, 0 to 1
kphasfreq =         (kfreeze == 1 ? 0 : iphasfreq)
areadpnt  phasor    kphasfreq
          chnset    areadpnt, "readpnt"
          endin

          instr     10
igainfix  =         .5

iwin      =         p4
ifiltab   =         giLiveBuf
apnt      init      0
icosintab =         giCosine
idisttab  =         giDisttab
apnt      chnget    "readpnt"

agrain    PartikkelSimpB ifiltab, apnt, gkgrainamp, gkgrainrate, gkgrainsize, gkdist, gkcent, gkposrand, gkcentrand, icosintab, idisttab, iwin

          outs      (agrain*igainfix)*.61, (agrain*igainfix)*.61

          endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
