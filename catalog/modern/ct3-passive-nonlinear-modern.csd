<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-passive-nonlinear-modern.csd: A Passive Nonlinear Filter
// Josep M. Comajuncosas. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 10, 1)

zakinit 2, 2

instr 1
  dur:i = 1 / 150
  timout 0, dur, noise
  turnoff
noise:
  amp:k = linen:k(1, dur / 5, dur, dur / 5)
  anoise:a = rand:a(amp)

  // anoise oscili kamp,150,1; see how a pnf corrupts
  // an innocent sine wave ;-)

  zaw anoise, 0
endin

instr 2            // passive nonlinear filter
  // after j.pierce & scott v. duyne / us patent 5,703,313
  // coded by josep m comajuncosas /NOV98
  att1:i = 0.998   // attenuation
  fco1:i = -0.058  // freq dependent decay

  back:a init 0
  fdbk:a init 0

  anoise:a = zar(0)
  input1:a = anoise + back
  out1:a = delay(input1, 1 / 150)
  lpf:a = filter2:a(out1 * att1, 1, 1, 1 + fco1, fco1)

  // passive nonlinear filter : a variable allpass filter
  // requires SR = KR to run the conditional

  // compute some parameters
  au:a = lpf - fdbk
  // au       =         adcrem - afdbk                          ; ??????sona millor!!!
  ku:k = downsamp(au)
  if ku < 0 goto or
  stiff:k = p4
  goto next
or:
  stiff = p5
next:
  fdbk = delay1(stiff * au)
  // the filter itself
  lpf2:a = biquad(lpf, stiff, 1, 0, 1, stiff, 0)

  input2:a = lpf2
  back = delay(input2, 1 / 150)

  outall out1 * 0.305
  zacl 0, 2
endin
</CsInstruments>
<CsScore>
i 1 0 1
i 2 0 5.5 -.3 -.2
s
i 1 0 1
i 2 0 5.5 .35 .32
s
i 1 0 1
i 2 0 5.5 -.85 -.55
s
i 1 0 1
i 2 0 5.5 -.35 -.32
s
i 1 0 1
i 2 0 5.5 -.15 -.02
s
i 1 0 1
i 2 0 5.5 .05 .15
s
e
</CsScore>
</CsoundSynthesizer>
