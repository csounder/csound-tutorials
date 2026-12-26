<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-audioplayer-modern.csd: Audio Player
// Colman O'Reilly. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ; AudioPlayer
// ; by Colman O'Reilly
// ; www.csoundforlive.com
gloop@global:k init 1   // Loop, 0 to 1
gpitch@global:k init 1  // Play speed, -4 to 4

seed 0

turnon 1
instr 1999              // the end
  event_i "e", 0, 33
endin

instr 1

  trig:k = metro(100)
  if (trig == 1) then
  change:k init 0       // Change
  endif

  kSwitch:k = changed(change)
  if kSwitch == 1 then
  turnoff2 2, 0, 0

  endif

endin

instr 2
  kpitch:k = tonek(gpitch, 20)
  gSfilename@global:S = "beats.wav"
  chn:i = filenchnls(gSfilename)

  if chn == 1 then
  inL:a = diskin2:a(gSfilename, gpitch, 0, i(gloop))
  inR:a = inL
  else
  inL, inR diskin2 gSfilename, gpitch, 0, i(gloop)
  endif
  outs inL * 0.85, inR * 0.85
endin

instr 3
  turnoff2 2, 0, 0
  gSfilename = "beats.wav"
endin
</CsInstruments>
<CsScore>
i 1999 0 33  // stops after 33 seconds
i 2    0 30
</CsScore>
</CsoundSynthesizer>
