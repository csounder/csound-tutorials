<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-chitchat-modern.csd: ChatGPT Writes an Instrument
// Unknown author. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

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
  outL:a = pluck(amplitudeL, pitchL + cpspch(7.0), pitchL + cpspch(7.0), 0, 1)
  outR:a = pluck(amplitudeR, pitchR + cpspch(7.0), pitchR + cpspch(7.0), 0, 1)
  // write the output to the left and right channels
  outs outL, outR

  // schedule the next instance of the instrument
  schedule(1, rnd(1.6), duration)
endin

schedule(1, 0, 1)  // start the instrument at time 0
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
