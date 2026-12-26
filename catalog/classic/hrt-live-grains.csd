<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hrt-live-grains.csd: Granular Synthesis of Live Sound
; Joachim Heintz. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; LIVE GRANULAR SYNTHESIS
; example for qutecsound
; written by joachim heintz
; jan 2010 / june 2011
; please send bug reports and suggestions
; to jh at joachimheintz.de

giWin1    ftgen     1, 0, 4096, 20, 1, 1         ; Hamming
giWin2    ftgen     2, 0, 4096, 20, 2, 1         ; von Hann
giWin3    ftgen     3, 0, 4096, 20, 3, 1         ; Triangle (Bartlett)
giWin4    ftgen     4, 0, 4096, 20, 4, 1         ; Blackman (3-term)
giWin5    ftgen     5, 0, 4096, 20, 5, 1         ; Blackman-Harris (4-term)
giWin6    ftgen     6, 0, 4096, 20, 6, 1         ; Gauss
giWin7    ftgen     7, 0, 4096, 20, 7, 1, 6      ; Kaiser
giWin8    ftgen     8, 0, 4096, 20, 8, 1         ; Rectangle
giWin9    ftgen     9, 0, 4096, 20, 9, 1         ; Sync
giLiveBuf ftgen     0, 0, 16384, 2, 0            ; buffer for writing and reading live input
giDisttab ftgen     0, 0, 32768, 7, 0, 32768, 1  ; for kdistribution
giCosine  ftgen     0, 0, 8193, 9, 1, 1, 90      ; cosine
giMaxGrLen =         0.1                         ; maximaum grain length in seconds

          opcode    PartikkelSimpB, a, iakkkkkkkiii

ifiltab, apnter, kgrainamp, kgrainrate, kgrainsize, kdist, kcent, kposrand, kcentrand, icosintab, idisttab, iwin xin

; amplitude
kamp      =         kgrainamp * 0dbfs
; transposition
kcentrand rand      kcentrand                    ; random transposition
iorig     =         1 / (ftlen(ifiltab)/sr)      ; original pitch
kwavfreq  =         iorig * cent(kcent + kcentrand)
; pointer
kposrand  =         (kposrand/1000) * (sr/ftlen(ifiltab)) ; random offset converted from ms to phase (0-1)
arndpos   linrand   kposrand                     ; random offset in phase values
asamplepos =         apnter + arndpos
; other parameters
imax_grains =         1000                       ; maximum number of grains per k-period
async     =         0                            ; no sync input
awavfm    =         0                            ; no audio input for fm

aout      partikkel kgrainrate, kdist, idisttab, async, 1, iwin, -1, -1, 0, 0, kgrainsize, kamp, -1, kwavfreq, 0, -1, \
                      -1, awavfm, -1, -1, icosintab, kgrainrate, 1, 1, -1, 0, ifiltab, ifiltab, ifiltab, ifiltab, -1, \
                      asamplepos, asamplepos, asamplepos, asamplepos, 1, 1, 1, 1, imax_grains
          xout      aout
          endop

          opcode    ShowLED_a, 0, Sakkk
; shows an audiosignal in an outvalue channel, in dB or raw amplitudes
; Soutchan: string as name of the outvalue channel
; asig: audio signal to be shown
; kdispfreq: refresh frequency of the display (Hz)
; kdb: 1 = show as db, 0 = show as raw amplitudes (both in the range 0-1)
; kdbrange: if idb=1: which dB range is shown
Soutchan, asig, ktrig, kdb, kdbrange xin
kdispval  max_k     asig, ktrig, 1
          if kdb != 0 then
kdb       =         dbfsamp(kdispval)
kval      =         (kdbrange + kdb) / kdbrange
          else
kval      =         kdispval
          endif
          if ktrig == 1 then

          endif
          endop

          opcode    ShowOver_a, 0, Sakk
; shows if asig has been larger than 1 and stays khold seconds
; Soutchan: string as name of the outvalue channel
; kdispfreq: refresh frequency of the display (Hz)
Soutchan, asig, ktrig, khold xin
kon       init      0
ktim      times
kstart    init      0
kend      init      0
khold     =         (khold < .01 ? .01 : khold)  ; avoiding too short hold times
kmax      max_k     asig, ktrig, 1
          if kon == 0 && kmax > 1 && ktrig == 1 then
kstart    =         ktim
kend      =         kstart + khold

kon       =         1
          endif
          if kon == 1 && ktim > kend && ktrig == 1 then

kon       =         0
          endif
          endop

          instr     1                            ; master instrument
; ;get live input and write to buffer (ftable) giLiveBuf
aLiveInPre diskin2   "fox.wav", 1, 0, 1          ; the live input
kingaindb init      -7.47692                     ; Input gain, -40 to 12
kLiveInGain =         ampdb(kingaindb)
aLiveInPost =         aLiveInPre * kLiveInGain
iphasfreq =         1 / (ftlen(giLiveBuf) / sr)  ; phasor frequency
kfreeze   init      0                            ; Granular: On
kphasfreq =         (kfreeze == 1 ? 0 : iphasfreq)
awritpnt  phasor    kphasfreq
          tablew    aLiveInPost, awritpnt, giLiveBuf, 1, 0, 1

; ;create an instrument for a readpointer which is giMaxGrLen seconds later than the writepointer
          event_i   "i", 2, giMaxGrLen, -1, iphasfreq

; ;show live input
gkTrigDisp metro     10
gkshowdb  init      1                            ; Range, 0 to 1: raw amps | dB
gkdbrange init      50                           ; dbrange, 1 to 1e+12
          ShowLED_a "LiveInPre", aLiveInPre, gkTrigDisp, gkshowdb, gkdbrange
          ShowOver_a "LiveInPreOver", aLiveInPre, gkTrigDisp, 2
          ShowLED_a "LiveInPost", aLiveInPost, gkTrigDisp, gkshowdb, gkdbrange
          ShowOver_a "LiveInPostOver", aLiveInPost, gkTrigDisp, 2

; ;select shape of the grain envelope and show it
kwinshape init      8                            ; Granular: Select window function, 0 to 8: Hamming | von Hann | Triangle | Blackman | Blackman-Harris | Gauss | Kaiser | Rectangle | Sync
; 5=Gauss, 6=Kaiser, 7=Rectangle, 8=Sync
          event_i   "i", 10, 0, -1, i(kwinshape)+1

; ;triggers i 10 at the beginning and whenever the grain envelope has changed
kchanged  changed   kwinshape                    ; sends 1 if the windowshape has changed
          if kchanged == 1 then
          event     "i", -10, 0, -1              ; turn off previous instance of i10
          event     "i", 10, 0, -1, kwinshape+1  ; turn on new instance
          endif
          endin

          instr     2                            ; creates the pointer for reading the buffer giLiveBuf
iphasfreq =         p4                           ; usual phasor frequency (calculated and sent by instr 1)
kfreeze   init      0                            ; Granular: On
kphasfreq =         (kfreeze == 1 ? 0 : iphasfreq) ; otherwise use kphasfreq
areadpnt  phasor    kphasfreq
          chnset    areadpnt, "readpnt"          ; sends areadpnt to the channel 'readpnt'
          endin

          instr     10                           ; performs granular synthesis
; ;parameters for the partikkel opcode
iwin      =         p4                           ; shape of the grain window
ifiltab   =         giLiveBuf                    ; buffer to read
apnt      init      0                            ; initializing the read pointer
kgrainrate init      151.829                     ; Granular: Grain rate, 1 to 1000
kgrainsize init      100                         ; Granular: Grain size, 1 to 1000
kcent     init      0                            ; Granular: Transposition, -10000 to 10000
kgraindb  init      -2.55484                     ; Output gain, -40 to 12
kgrainamp =         ampdb(kgraindb)
kdist     init      1                            ; Granular: Periodic, 0 to 1
kposrand  init      1.88679                      ; Granular: Position random, 0 to 1000
kcentrand init      0                            ; Granular: Cents random, 0 to 1000
icosintab =         giCosine                     ; ftable with a cosine waveform
idisttab  =         giDisttab                    ; ftable with values for scattered distribution
apnt      chnget    "readpnt"                    ; pointer generated

; ;granular synthesis
agrain    PartikkelSimpB ifiltab, apnt, kgrainamp, kgrainrate, kgrainsize, kdist, kcent, kposrand, kcentrand, icosintab, idisttab, iwin
          outall    agrain*.37

; ;show output
          ShowLED_a "out", agrain, gkTrigDisp, gkshowdb, gkdbrange
          ShowOver_a "outover", agrain, gkTrigDisp, 2
          endin
</CsInstruments>
<CsScore>
i 1 0 36
e
</CsScore>
</CsoundSynthesizer>
