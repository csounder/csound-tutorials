<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jou-cue-presets.csd: One Keyboard, Three Cues
; Joachim Heintz. From The Csound Catalog: The Csound Journal. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giSin     ftgen     0, 0, 1024, 10, 1
giHann    ftgen     0, 0, 4096, 20, 2
          seed      0

          instr     Master
; receive the value of the widget "cue"
gkCue     init      2   ; cue, 1 to 1e+12
          endin

          instr     Midi

iNotNum   =         p4
iVel      =         p5

; ;CUES FORWARD / REWIND
iCue      =         i(gkCue)
          if iNotNum == 72 then

          igoto end
          elseif iNotNum == 48 then

          igoto end
          endif

; ;SINGLE PRESETS / CUES
; ;CUE 1: general instrument call for all notes
          if iCue == 1 then
          event_i   "i", "cue1", 0, 1, iNotNum, iVel

; ;CUE 2: different instruments for each midi key
          elseif iCue == 2 then
          if iNotNum < 60 then
          event_i   "i", "cue2a", 0, 1, iNotNum, iVel
          else
          event_i   "i", "cue2b", 0, 1, iNotNum, iVel
          endif
          endif

end:
          turnoff
          endin

          instr     cue1
; e.g. mode
p3        =         10
iFq1      =         cpsmidinn(p4)
iQ        random    50, 300
aImp      mpulse    p5*.2/127, p3
iFq2      =         iFq1 * 1.47
iFq3      =         iFq1 * 2.09
iFq4      =         iFq1 * 2.56
aMode1    mode      aImp, iFq1, iQ
aMode2    mode      aImp, iFq2, iQ
aMode3    mode      aImp, iFq3, iQ
aMode4    mode      aImp, iFq4, iQ
aMode     =         aMode1 + aMode2 + aMode3 + aMode4
          outs      aMode*1.5, aMode*1.5
          endin

          instr     cue2a
; e.g. sample (different durations, volumes, skiptimes, speeds)
Sfile     =         "fox.wav"
iFilLen   filelen   Sfile
idur      random    .1, 1
idb       random    -18, 0
iskip     random    0, iFilLen-idur
ispeed    random    -2, 2
idir      random    -1, 1
idir      =         (idir < 0 ? -1 : 1)
ispeed    pow       2, ispeed
aFox      diskin    Sfile, ispeed*idir, iskip, 1
kenv      linseg    0, .01, ampdb(idb), p3-.02, ampdb(idb), .01, 0
          outs      (aFox*kenv)*1.5
          endin

          instr     cue2b
; e.g. granular
iLen      random    3, 10
p3        =         iLen
; ifreq   =         cpsmidinn(p4)
ifreq     random    200, 400
idens     random    10, 100
iamp      =         1 / idens
igraindur random    0.01, 0.3
imgdur    =         .3  ; maximum grain dur
aGrain    grain     iamp, ifreq, idens, iamp, 0, igraindur, giSin, giHann, imgdur, 1
aGrain    linen     aGrain*p5*.01, p3/10, p3, p3/10
          outs      aGrain*1.5, aGrain*1.5
          endin
</CsInstruments>
<CsScore>
i "Master" 0 14
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i "Midi" 0   0.66 48 100
i "Midi" 0.6 0.66 55 80
i "Midi" 1.2 0.66 60 90
i "Midi" 1.8 0.66 63 85
i "Midi" 2.4 0.66 67 95
i "Midi" 3   0.66 72 110
i "Midi" 3.6 0.66 70 90
i "Midi" 4.2 1.32 67 80
i "Midi" 5.4 3    48 85
i "Midi" 5.4 3    60 85
i "Midi" 5.4 3    63 85
i "Midi" 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
