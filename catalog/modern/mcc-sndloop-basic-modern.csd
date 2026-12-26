<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-sndloop-basic-modern.csd: Record Four Seconds and Loop Them
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1999                    // the end
  event_i "e", 0, 17
endin

instr 10                      // gui
  trig:k = metro(10)
  if (trig == 1) then
  gtrig@global:k init 0       // Rec-play/stop
  trigOn:k = trigger(gtrig, 0.5, 0)
  schedkwhen trigOn, 0, 0, 2, 0, 0.01
  gmute@global:k init 0       // Mute_Live
  gdur@global:k init 4        // Duration
  gpitch@global:k init 1.008  // Pitch
  gfad@global:k init 1.38     // Crossfade
  gInGain@global:k init 0.8   // Input_Gain
  endif
endin

instr 1                       // MIDI activated instrument - reads MIDI note values
  cps:i = cpsmidinn(p4)       // read pitch values (in hertz) from a connected MIDI keyboard
  freqratio:i = cps / 261.626 // derive a frequency RATI0 (base frequency is middle c)

  gpitch init freqratio       // SET gkpitch TO ifreqratio.
endin

instr 2                       // restarts instr 3 when record-play/stop is pressed
  turnon 3
endin

instr 3                       // sound producing instrument
  recflag:k init 0

  ain:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  sig:a, rec:k sndloop ain * gInGain, gpitch, gtrig, i(gdur), i(gfad)

  update:k = changed(rec)     // IF krec CHANGES, (I.E. STATE CHANGES FROM RECORDING TO PLAYBACK), kupdate WILL BE MOMENTARILY 1

  if update=1 then

  endif

  recflag = max:k(rec, recflag)

  if gmute=1 then
  if (recflag == 1 && rec == 0) then
  outs sig, sig               // send audio to output
  endif
  else
  outs sig, sig               // send audio to output
  endif
endin
</CsInstruments>
<CsScore>
i 1999 0 17  // stops after 17 seconds
i 10   0 14  // GUI

i 2 0 14  // INSTRUMENT PLAYS FOR 1 HOUR (AND SUSTAINS REALTIME PERFORMANCE)
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
