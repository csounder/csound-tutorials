<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hrt-accordizer.csd: Accordizer
; Joachim Heintz. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; LIVE ACCORDIZER
; example for qutecsound
; written by joachim heintz
; may 2011
; please send bug reports and suggestions
; to jh at joachimheintz.de

gifftsiz  =         1024                 ; fft size
giovlap   =         gifftsiz / 4         ; overlap
giwinsiz  =         gifftsiz * 2         ; window size
giwintyp  =         1                    ; von hann window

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
khold     =         (khold < .01 ? .01 : khold) ; avoiding too short hold times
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

          opcode    Y_x4p_k, k, kkkkk
; calculates y from two given points in x dimension, two in y dimension, and an x input, at i-rate
kx, kx1, kx2, ky1, ky2 xin
kmm       =         (ky2-ky1) / (kx2-kx1)
knn       =         ky1 - kmm*kx1
ky        =         kmm*kx + knn
          xout      ky
          endop

          instr     1                    ; master instrument
; ;get live input
kinchnl   init      1                    ; inchnl, 1 to 1e+12
aLiveInPre diskin2   "fox.wav", 1, 0, 1  ; the live input
kingaindb init      0.276923             ; Input gain, -40 to 12
kLiveInGain =         ampdb(kingaindb)
aLiveInPost =         aLiveInPre * kLiveInGain

; ;show live input
gkTrigDisp metro     10
gkshowdb  init      1                    ; Range, 0 to 1: raw amps | dB
gkdbrange init      50                   ; dbrange, 1 to 1e+12
          ShowLED_a "LiveInPre", aLiveInPre, gkTrigDisp, gkshowdb, gkdbrange
          ShowOver_a "LiveInPreOver", aLiveInPre, gkTrigDisp, 2
          ShowLED_a "LiveInPost", aLiveInPost, gkTrigDisp, gkshowdb, gkdbrange
          ShowOver_a "LiveInPostOver", aLiveInPost, gkTrigDisp, 2

; ;get values for transpositions
krmstim   init      0.001                ; Accordizer: Current RMS, 0.001 to 1
kthreshup init      -20                  ; Accordizer: Upper threshold, -50 to 0
kcentup   init      50                   ; centup, 0 to 1e+12
kthreshlow init      -40                 ; Accordizer: Lower threshold, -50 to 0
kcentlow  init      450                  ; centlow, 0 to 1e+12

; ;analyze rms and show it
ktrig     metro     1
krms      rms       aLiveInPost, 1
kdb       =         dbamp(krms)
kmeanamp  max_k     aLiveInPost, ktrig, 1

; ;calculate transposition values from current rms
kcent     Y_x4p_k   kdb, kthreshlow, kthreshup, kcentlow, kcentup
          if kcentup < kcentlow then     ; change names if kcentlow is larger than kcentup
kcentupcp =         kcentup
kcentup   =         kcentlow
kcentlow  =         kcentupcp
          endif
kcent     =         (kcent < kcentlow ? kcentlow : (kcent > kcentup ? kcentup : kcent))

; ;perform fft and create 6 transposition values
fbas      pvsanal   aLiveInPost, gifftsiz, giovlap, giwinsiz, giwintyp
ftrans1   pvscale   fbas, cent(kcent)
ftrans2   pvscale   fbas, cent(2*kcent)
ftrans3   pvscale   fbas, cent(3*kcent)
ftrans4   pvscale   fbas, cent(-kcent)
ftrans5   pvscale   fbas, cent(-2*kcent)
ftrans6   pvscale   fbas, cent(-3*kcent)

; ;resynthesize and mix
atrans1   pvsynth   ftrans1
atrans2   pvsynth   ftrans2
atrans3   pvsynth   ftrans3
atrans4   pvsynth   ftrans4
atrans5   pvsynth   ftrans5
atrans6   pvsynth   ftrans6
amix      =         atrans1 + atrans2 + atrans3 + atrans4 + atrans5 + atrans6

; ;output
koutgaindb init      -0.696774           ; Output gain, -40 to 12
aout      =         amix* ampdb(koutgaindb)
          outs      aout*.38, aout*.38

; ;show output
          ShowLED_a "out", aout, gkTrigDisp, gkshowdb, gkdbrange
          ShowOver_a "outover", aout, gkTrigDisp, 2

          endin
</CsInstruments>
<CsScore>
i 1 0 36
e
</CsScore>
</CsoundSynthesizer>
