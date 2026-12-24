<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-timed-sequences-modern.csd: A Score Inside a Table
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// width | height | x | y
// text boxes            type | font | size | width | height | x | y

// VALUE DISPLAY BOXES   iwidth iheight ix,  iy

// instructions and info panel                   width | height | x | y
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gwave@global:i = ftgen(0, 0, 4096, 10, 1, 0, 0, 1 / 8, 0, 1 / 20, 0, 0, 1 / 40) // a waveform
gscale@global:i = ftgen(0, 0, 128, -23, "scale")   // phrase from external text file
instr 1                                            // note triggering instrument
  itempo:i = p4                                    // tempo value from p4
  BPS:k = itempo / 60                              // derive beats-per-second
  beats:i = 4                                      // number of beats in loop
  phase:k = phasor:k(BPS / beats)                  // define phasor according to beats-per-second and number of beat in phrase
  pointer:k = phase * beats + 0.99                 // multiply phase value by number of beats, offset by almost 1 (this is to ensure the first event on beat one is always triggered)
  kp1:k init 0                                     // initialise p-field variables
  kp2:k init 0                                     // initialise p-field variables
  kp3:k init 0                                     // initialise p-field variables
  kp4:k init 0                                     // initialise p-field variables
  ktrigger:k = timedseq(pointer, gscale, kp1, kp2, kp3, kp4) // read current trigger and p-fields from function table
  schedkwhen ktrigger, 0, 0, 2, 0, kp3 / BPS, kp4  // p3 values are scaled according to tempo (although they could be left unscaled
endin

instr 2                                            // sound generating instrument
  env:a = line:a(1, (p3), 0)                       // amplitude envelope
  sig:a = oscili:a(0.4 * env, cpspch(p4), gwave)   // oscillator
  lpf:k = expon:k(20000, p3, cpspch(p4))
  sig = butlp(sig, lpf)
  sig = butlp(sig, lpf)
  outall sig                                       // send audio to output
endin

instr 3                                            // prints time
  time:k = timeinsts()
  time = int(time)
endin
</CsInstruments>
<CsScore>
// p1 | p2 | p3 | p4(tempo)
i 1 0 4  60  // PLAY PHRASE ONCE AT 60BPM
i 1 5 2  120  // PLAY PHRASE ONCE AT 120BPM
i 1 8 4  240  // PLAY PHRASE FOUR TIMES AT 240BPM
i 3 0 12  // PRINTS TIME
</CsScore>
</CsoundSynthesizer>
