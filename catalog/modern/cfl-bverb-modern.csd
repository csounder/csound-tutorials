<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-bverb-modern.csd: BVerb
// Richard Boulanger, Colman O'Reilly. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// ;  BVerb
// ; by Richard Boulanger
// ;  an adaptation of the instrument "Swirl" from
// ;  "Trapped in Convert"
// ; Adapted for CsoundForLive by Colman O'Reilly
// ; www.csoundforlive.com

gpan@global:k init 5                     // Wet L, 0 to 20
grvt@global:k init 0.9                   // Reverb time, 0.001 to 1
gmix@global:k init 0.5                   // Incoming mix, 0 to 1
gfco@global:k init 12000                 // H fdamp, 1000 to 18000
seed 0

turnon 10
instr 1999                               // the end
  event_i "e", 0, 30
endin

instr 10
  kevent:k init 1
  if (kevent == 1) then
  kevent = 7
  event "i", 1, 0, 31536000
  endif
endin

instr 1
  inL:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  inR:a = inL
  sig:a = (inL + inR) * 0.5

  k1:k = oscil:k(0.5, gpan, 1)
  k2:k = 0.5 + k1
  k3:k = 1 - k2
  sig, sig1:a reverbsc sig, sig, grvt, gfco

  outL:a = (inL * (1 - gmix)) + (sig * k2 * gmix)
  outR:a = (((sig * k3) * (-1)) * gmix) + (inR * (1 - gmix))

  outL = dcblock2(outL)
  outR = dcblock2(outR)

  outs outL, outR

endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
