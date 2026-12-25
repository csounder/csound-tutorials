<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-chitchat-birthday-modern.csd: For John ffitch at 77
// Richard Boulanger. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

grvbL@global:a init 0
grvbR@global:a init 0

alwayson "reverb"
instr 1999         // the end
  event_i "e", 0, 30
endin

instr 1
  // generate a random pitch, amplitude, and duration
  pitchL:i = cpspch(rnd(8.01))
  pitchR:i = cpspch(rnd(8.01))
  amplitudeL:i = rnd(0.5)
  amplitudeR:i = rnd(0.6)
  duration:i = rnd(4)

  // play the pitch for the specified duration
  outL:a = pluck(amplitudeL, pitchL + cpspch(9.01), pitchL + cpspch(7.01), 0, 1)
  outR:a = pluck(amplitudeR, pitchR + cpspch(7.01), pitchR + cpspch(9.01), 0, 1)

  // write the output to the left and right channels
  outs outL, outR

  vincr grvbL, outL * rnd(1)
  vincr grvbR, outR * rnd(1)

  // schedule the next instance of the instrument
  schedule(1, rnd(1.6), duration)
endin

instr reverb
  denorm grvbL, grvbR
  rvbL:a, rvbR:a freeverb grvbL, grvbR, 0.93, 0.39, sr, 0
  outs rvbL, rvbR
  clear grvbL, grvbR
endin

schedule(1, 0, 1)  // start the instrument at time 0
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
