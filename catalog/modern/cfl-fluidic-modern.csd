<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-fluidic-modern.csd: FLUIDic
// Matthew Hines, Colman O'Reilly. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// ; PVS Smooth
// ; by Matthew Hines and Colman O'Reilly
// ; www.csoundforlive.com
// ; www.matthewhines.com

gampcoarseL@global:k init 0   // Amplitude smooth coarse left, 0 to 0.9
gfrqcoarseL@global:k init 0   // Frequency smooth coarse left, 0 to 0.9
gampfineL@global:k init 0.01  // Amplitude smooth fine left, 0 to 0.1
gfrqfineL@global:k init 0.01  // Frequency smooth fine left, 0 to 0.1
gampcoarseR@global:k init 0   // Amplitude smooth coarse right, 0 to 0.9
gfrqcoarseR@global:k init 0   // Frequency smooth coarse right, 0 to 0.9
gampfineR@global:k init 0.01  // Amplitude smooth fine right, 0 to 0.1
gfrqfineR@global:k init 0.01  // Frequency smooth fine right, 0 to 0.1
seed 0
instr 1999                    // the end
  event_i "e", 0, 30
endin

instr 1

  kevent:k init 1
  if (kevent == 1) then
  kevent = 7
  event "i", 2, 0, 31536000
  endif

endin

instr 2
  inL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  inR:a = inL

  ampL:k = gampcoarseL + gampfineL
  ampR:k = gampcoarseR + gampfineR
  frqL:k = gfrqcoarseL + gfrqfineL
  frqR:k = gfrqcoarseR + gfrqfineR

  fsig1:f = pvsanal(inL, 1024, 256, 2048, 0)
  fsig2:f = pvsanal(inR, 1024, 256, 2048, 0)
  fsig3:f = pvsmooth(fsig1, ampL, frqL)
  fsig4:f = pvsmooth(fsig2, ampR, frqR)
  outL:a = pvsynth(fsig3)
  outR:a = pvsynth(fsig4)

  outs outL * 3.4, outR * 3.4

endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
i 1 0 40
</CsScore>
</CsoundSynthesizer>
