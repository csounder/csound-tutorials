<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-man-pconvolve-modern.csd: Partitioned Convolution
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  mix:k = 0.5                           // Wet/dry mix. Vary as desired.
  vol:k = 0.05 * mix                    // Overall volume level of reverb. May need to adjust
  // when wet/dry mix is changed, to avoid clipping.

  // do some safety checking to make sure we the parameters a good
  mix = (mix < 0 || mix > 1 ? 0.5 : mix)
  vol = (vol < 0 ? 0 : 0.5 * vol * mix)

  // size of each convolution partion -- for best performance, this parameter needs to be tweaked
  partitionsize:i = p4

  // calculate latency of pconvolve opcode
  del:i = (ksmps < partitionsize ? partitionsize + ksmps : partitionsize) / sr

  // actual processing
  al:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  ar:a = al
  wetl:a, wetr:a pconvolve vol * (al + ar), "z-kickroll.wav", partitionsize
  // Delay dry signal, to align it with the convoled sig
  dryl:a = delay((1 - mix) * al, del)
  dryr:a = delay((1 - mix) * al, del)
  outs (dryl + wetl) * 0.35, (dryr + wetr) * 0.35

endin

instr 2

  mix:i = 0.5                           // Wet/dry mix. Vary as desired.
  vol:i = 0.05 * mix                    // Overall volume level of reverb. May need to adjust
  // when wet/dry mix is changed, to avoid clipping.
  partitionsize:i = 1024                // size of each convolution partion
  del:i = (ksmps < partitionsize ? partitionsize + ksmps : partitionsize) / sr // latency of pconvolve opcode

  kcount:k init del * kr
  // since we are using a soundin [instead of ins] we can
  // do a kind of "look ahead" by looping during one k-pass
  // without output, creating zero-latency
loop:
  sig:a = soundin(p4, 0)
  wetl:a, wetr:a pconvolve vol * (sig), "rv_stereo.wav", partitionsize
  dry:a = delay((1 - mix) * sig, del)   // Delay dry signal, to align it with
  kcount = kcount - 1
  if kcount > 0 kgoto loop
  outs (wetl + dry) * 0.35, (wetr + dry) * 0.35

endin
</CsInstruments>
<CsScore>
i 1 0 20 1024  // play live for 20 seconds

i 2 20 5 "z-fox.wav"
i 2 25 5 "z-flute.aiff"

e
</CsScore>
</CsoundSynthesizer>
