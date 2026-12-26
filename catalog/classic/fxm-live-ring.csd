<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-live-ring.csd: Ring Modulation or Amplitude Modulation
; Joachim Heintz. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; LIVE RING MODULATION / AMPLITUDE MODULATION
; example for qutecsound
; written by joachim heintz
; may 2011
; please send bug reports and suggestions
; to jh at joachimheintz.de

gisine    ftgen     0, 0, 1024, 10, 1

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
; ;get live input
kinchnl   init      1                            ; inchnl, 1 to 1e+12
aLiveInPre diskin2   "fox.wav", 1, 0, 1          ; the live input
kingaindb init      -0.923077                    ; Input gain, -40 to 12
kLiveInGain =         ampdb(kingaindb)
aLiveInPost =         aLiveInPre * kLiveInGain

; ;show live input
gkTrigDisp metro     10
gkshowdb  init      1                            ; Range, 0 to 1: raw amps | dB
gkdbrange init      50                           ; dbrange, 1 to 1e+12
          ShowLED_a "LiveInPre", aLiveInPre, gkTrigDisp, gkshowdb, gkdbrange
          ShowOver_a "LiveInPreOver", aLiveInPre, gkTrigDisp, 2
          ShowLED_a "LiveInPost", aLiveInPost, gkTrigDisp, gkshowdb, gkdbrange
          ShowOver_a "LiveInPostOver", aLiveInPost, gkTrigDisp, 2

; ;ring modulation
kmodfreq  init      316.344                      ; modfreq, 0 to 1e+12
asine     poscil    1, kmodfreq, gisine
amod      =         aLiveInPost * asine

; ;mix
kmix      init      0.073                        ; Ring-/ amplitude modulation mix, 0 to 1
koutgaindb init      -0.851613                   ; Output gain, -40 to 12
aout      =         (amod * (1-kmix) + aLiveInPost * kmix) * ampdb(koutgaindb)
          outch     1, aout, 2, aout

; ;show output
          ShowLED_a "out", aout, gkTrigDisp, gkshowdb, gkdbrange
          ShowOver_a "outover", aout, gkTrigDisp, 2
          endin
</CsInstruments>
<CsScore>
i 1 0 30
e
</CsScore>
</CsoundSynthesizer>
