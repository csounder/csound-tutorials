<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-moog-math-modern.csd: The Moog Filter in Equations
// Josep M. Comajuncosas. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Josep M Comajuncosas

instr 1                                    // moog 24 db (4 pole) LPF with resonance !!
  setksmps 1
  // based on papers by Stilson & Smith
  // coded in C by (?)
  // ported to Csound by Josep M Comajuncosas

  out0:k init 0
  out4:k init 0

  ap1:k init 0
  ap2:k init 0
  ap3:k init 0
  ap4:k init 0

  in1:k init 0
  in2:k init 0
  in3:k init 0
  in4:k init 0

  // sound source: put here what you want
  input:k = rand:k(10000)

  // kfcon / kresin BETWEEN 0 AND 1
  // WORKS BEST BETWEEN 0 ~ sr/4 Hz (OR sr/6...)

  limres:i = 10000                         // an empyrical value to play with
  fco:k = linseg:k(100, p3 / 2, 5000, p3 / 2, 1000) // FILTER CUTOFF FREQUENCY (SUGGESTED 0 TO sr/4)
  resin:k = linseg:k(0.25, p3 / 2, 0.5, p3 / 2, 0.99) // resonance amount (0 to 1 -oscillation)

  fcon:k = 2 * fco / sr                    // normalized freq. 0 to nyquist

  reso:k = 1 - fcon                        // empyrical tuning
  reso = 1 + 3.5 * reso * reso
  reso = reso * resin

  fcon = fcon * 2.0 - 1.0

  reso = reso * out4

  // limit resonance (just simple clipping...)
  reso = (reso > limres ? limres : reso)
  reso = (reso < -limres ? -limres : reso)

  out0 = input - reso                      // feedback!

  // lowpass 1
  ap1 = (out0 - ap1) * fcon + in1          // allpass section
  in1 = out0
  out1:k = (out0 + ap1) * 0.5              // combine with kinput

  // lowpass 2
  ap2 = (out1 - ap2) * fcon + in2
  in2 = out1
  out2:k = (out1 + ap2) * 0.5

  // lowpass 3
  ap3 = (out2 - ap3) * fcon + in3
  in3 = out2
  out3:k = (out2 + ap3) * 0.5

  // lowpass 4
  ap4 = (out3 - ap4) * fcon + in4
  in4 = out3
  out4 = (out3 + ap4) * 0.5

  aout:a = upsamp(out4)
  outall aout / 10240

endin

instr 4                                    // 24 db LPF with resonance. can self-oscillate !
  setksmps 1
  // loosely based on some papers by Stilson & Smith (CCRMA)
  // coded by Josep M Comajuncosas / jan498

  aout:a init 0
  amp:i = 10000                            // intended maximum amplitude
  freq:k = 100
  ifco:i = p4                              // KEEP IT WELL BELOW sr/4 OR LESS

  env:k = linen:k(1, 0.05, p3, p3 - 0.25)
  res:k = env * 3.9                        // resonance (0,4)
  // 4 for self-oscillation, but be careful
  kfco:k = freq + ifco * env               // filter cutoff frequency

  fcn:k = kfco / sr                        // frequency normalized (0, 1/4)
  corr:k = 1 - 4 * fcn                     // some empyrical tuning...
  res = res / corr                         // more feedback for higher frequencies
  // THIS IS TO COMPENSATE FOR THE WORSE EFFICIENCY OF THE FILTER AT HIGH kfco
  // (PHASE RESP. AT kfco GOES FROM pi/4 AT ~ 0 Hz TO 0 AT sr/4 FOR A 1st ORDER IIR LPF)
  // THIS ALSO MAKES IMPOSSIBLE TO USE FREQUENCIES ABOVE sr/4

  sig:a = buzz(1, freq, sr / (2 * freq), 1) // sound source, what you want

  rez:a = sig - res * aout                 // inverted feedback to the filter
  // AS PH. RESP. OF A 4 STAGE LPF AT kfco IS 180=BA BUT  AT DC & sr/2 =  0==BA
  // INVERTING IT IN THE FEEDBACK LOOP CAUSES THE FILTER TO EMPHASIZE kfco("CORNER PEAKING")
  lpf:a = tone(rez, kfco)                  // 4 CASCADED 1st ORDER IIR LPF
  lpf = tone(lpf, kfco)
  lpf = tone(lpf, kfco)
  aout = tone(lpf, kfco)

  outall (aout * amp * corr * 20) / 10240  // a minimum equalisation
  // 20 is empyrical, you may have to remove it for other sound sources
  // BUT EVEN THUS THE AMPLITUDE OBVIOUSLY INCREASES WITH kfco.
endin
</CsInstruments>
<CsScore>
f 1 0 32769 10 1
i 1 0 10
s
i 1 0  3 380
i 1 3  . 570
i 1 6  . 1067
i 1 9  . 2473
i 1 12 . 5062
i 1 15 . 7041
s
f 1 0 32769 10 1
i 4 0 3 380
i 4 3 . 570
i 4 6 . 1067
i 4 9 . 2473
e
</CsScore>
</CsoundSynthesizer>
