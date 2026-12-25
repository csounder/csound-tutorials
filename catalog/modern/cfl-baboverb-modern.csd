<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-baboverb-modern.csd: BABO Verb
// Colman O'Reilly. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ;  Ball Within The Box Reverb
// ; by Colman O'Reilly
// ; www.csoundforlive.com

gkx@global:k init 6         // X1, 1 to 60
gky@global:k init 4         // Y1, 1 to 60
gkz@global:k init 3         // Z1, 1 to 100
gxsize@global:k init 14.39  // X2, 1 to 100
gysize@global:k init 11.86  // Y2, 1 to 100
gzsize@global:k init 10     // Z2, 1 to 100
seed 0

turnon 1
instr 1999                  // the end
  event_i "e", 0, 30
endin

instr 1

  kevent:k init 1
  if (kevent == 1) then
  kevent = 7
  event "i", 2, 0.3, 31536000
  endif
endin

instr 2
  inL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  inR:a = inL
  input:a = (inL + inR) * 0.5

  denorm input

  kSwitch:k = changed(gxsize, gysize, gzsize, gkx, gky, gkz)
  if kSwitch=1 then
  reinit START
  endif

START:
  outL:a, outR:a babo input * 0.9, gkx, gky, gkz, max:i(i(gxsize), 0.1), max:i(i(gysize), 0.1), max:i(i(gzsize), 0.1)
  rireturn

  outL = dcblock2(outL)
  outR = dcblock2(outR)

  outs outL, outR

endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
