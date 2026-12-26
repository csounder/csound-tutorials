<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-solina-chorus-modern.csd: Solina Chorus
// Kevin Welsh. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

g_solina_parabola@global:i = ftgen(0, 0, 65537, 19, 0.5, 1, 180, 1)

// ; 3 sine wave LFOs, 120 degrees out of phase
opcode sol_lfo_3(freq:k, amp:k, ksplit:k):(a, a, a)

  phs1:a = phasor:a(freq)
  phs2:a = phasor:a(freq, 0.5)

  // smooth switch of ksplit to avoid clicks, using BYPASS macro
  ksplit = port(ksplit, 0.0825)
  asplit:a = interp(ksplit)
  aphs:a = (phs2 * asplit) + (phs1 * (1 - asplit))

  a0:a = tablei:a(aphs, g_solina_parabola, 1, 0, 1)
  a120:a = tablei:a(aphs, g_solina_parabola, 1, 0.333, 1)
  a240:a = tablei:a(aphs, g_solina_parabola, 1, -0.333, 1)

  xout a0 * amp, (a120 * amp), (a240 * amp)
endop

opcode solina_chorus_stereo(Left:a, Right:a, lfo_freq1:k, lfo_amp1:k, lfo_freq2:k, lfo_amp2:k, split:k):(a, a)

  imax:i = 100

  // ; slow lfo
  as1:a, as2:a, as3:a sol_lfo_3 lfo_freq1, lfo_amp1, 0

  // ; fast lfo
  af1:a, af2:a, af3:a sol_lfo_3 lfo_freq2, lfo_amp2, 0

  // ; slow lfo
  sr1:a, sr2:a, sr3:a sol_lfo_3 lfo_freq1, lfo_amp1, split

  // ; fast lfo
  fr1:a, fr2:a, fr3:a sol_lfo_3 lfo_freq2, lfo_amp2, split

  at1:a = limit(as1 + af1 + 5, 0.0, imax)
  at2:a = limit(as2 + af2 + 5, 0.0, imax)
  at3:a = limit(as3 + af3 + 5, 0.0, imax)

  tr1:a = limit(sr1 + fr1 + 5, 0.0, imax)
  tr2:a = limit(sr2 + fr2 + 5, 0.0, imax)
  tr3:a = limit(sr3 + fr3 + 5, 0.0, imax)

  aL1:a = vdelay3(Left, at1, imax)
  aL2:a = vdelay3(Left, at2, imax)
  aL3:a = vdelay3(Left, at3, imax)

  aR1:a = vdelay3(Right, tr1, imax)
  aR2:a = vdelay3(Right, tr2, imax)
  aR3:a = vdelay3(Right, tr3, imax)

  xout aL1 + aL2 + aL3 / 3, (aR1 + aR2 + aR3) / 3
endop

// opcode to clip to a certain level and report back if clipped
opcode quickclip, ak, aj
  sig:a, cliplev:i xin

  if (cliplev < 0) then
  cliplev:i = 0.99
  endif

  // pre limiting here helps catch clipping on extreme amps
  sig = limit:a(sig, -1.125 * cliplev, cliplev * 1.125)
  kclip:k = rms(sig)

  if (kclip >= cliplev) then
  kclip = 1
  else
  kclip = 0
  endif

  xout sig, kclip
endop

// stereo version of quickclip calls mono version
opcode quickclip, aak, aaj
  sigL:a, sigR:a, cliplev:i xin
  sigL, clipL:k quickclip sigL, cliplev
  sigR, clipR:k quickclip sigR, cliplev
  kclip:k = clipL == 1 || clipR == 1 ? 1 : 0
  xout sigL, sigR, kclip
endop

instr 1

  test:k init 0      // In/out: Test

  mono:k init 0      // In/out: On
  kbypass:k init 0   // In/out: OL
  postgain:k = ampdb(0)
  drywet:k init 1    // In/out: Dry/wet, -1 to 1
  kbalance:k init 0  // In/out: Balance, -1 to 1

  fscale:k init 1    // Controls: Frequency scale, 0.01 to 20000
  ascale:k init 1    // Controls: Amplitude scale, 0.01 to 100
  split:k init 0     // Controls: On
  freq1:k init 0.5   // Lfo 1: Frequency, 0.01 to 1
  freq2:k init 0.75  // Lfo 2: Frequency, 0.01 to 1
  amp1:k init 0.5    // Lfo 1: Amplitude, 0 to 1
  amp2:k init 0.25   // Lfo 2: Amplitude, 0 to 1

  // change bypass text
  if changed(kbypass) == 1 then
  if (kbypass == 1) then
  Sbuf:S = strcpyk("text(\"Bypassed\")")
  Sbuf2:S = strcpyk("visible(0)")
  else
  Sbuf = strcpyk("text(\"Bypass\")")
  Sbuf2 = strcpyk("visible(1)")
  endif
  chnset Sbuf, "bypass-c"
  chnset Sbuf2, "lfo1-c"
  chnset Sbuf2, "lfo2-c"
  chnset Sbuf2, "drywet-c"
  chnset Sbuf2, "gain-c"
  chnset Sbuf2, "mono-c"
  chnset Sbuf2, "control-c"
  endif

  // change mono/stereo text
  if changed(mono) == 1 then
  if (mono == 1) then
  Sbuf = strcpyk("text(\"Mono L + R\")")
  else
  Sbuf = strcpyk("text(\"Stereo In\")")
  endif
  chnset Sbuf, "mono-c"
  endif

  // change mono/stereo effect text
  if changed(split) == 1 then
  if (split == 1) then
  Sbuf = strcpyk("text(\"Stereo Chorus\")")
  else
  Sbuf = strcpyk("text(\"Mono Chorus\")")
  endif
  chnset Sbuf, "split-c"
  endif

  // handle audio inputs
  inL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  inR:a = diskin2:a("fox.wav", 1, 0, 1) // the live input

  if test == 1 then
  inL = oscil:a(0.75, 440)
  // ainL        diskin "fox.wav", 1, 0, 1
  inR = inL
  // ainL, ainR diskin "stereotest.wav", 1, 0, 1
  endif
  igoto test_init
  kgoto init_skip
test_init:
  Sbuf = strcpyk("visible(1)")
  chnset Sbuf, "test-c"

init_skip:

  // mono collapse
  if mono == 0 then
  sigL:a = inL
  sigR:a = inR
  else
  sigL = (inL + inR) * 0.5
  sigR = sigL
  endif

  // store for dry/wet
  srcL:a = sigL
  srcR:a = sigR

  // check for and display input clipping
  sigL, sigR, kclip:k quickclip srcL, srcR
  if changed(kclip) == 1 then
  chnset sprintfk("value(%d)", kclip == 1 ? 1 : 0), "in-clip-c"
  endif

  sigL, sigR solina_chorus_stereo sigL, sigR, freq1, amp1, freq2, amp2, split

  // dry/wet balance snippet
  sigL = (srcL * abs((drywet * 0.5) - 0.5)) + (sigL * ((drywet * 0.5) + 0.5))
  sigR = (srcR * abs((drywet * 0.5) - 0.5)) + (sigR * ((drywet * 0.5) + 0.5))

  // apply gain
  sigL = sigL * postgain
  sigR = sigR * postgain

  // smooth bypass swap to avoid clicks
  kbypass = port(kbypass, 0.005)
  abypass:a = interp(kbypass)
  sigL = (inL * abypass) + (sigL * (1 - abypass))
  sigR = (inR * abypass) + (sigR * (1 - abypass))

  // stereo balance snippet
  balL:a = (sigL * abs((kbalance - 1) * 0.5)) + (sigR * max(0, (kbalance * -0.5)))
  balR:a = (sigR * abs((kbalance + 1) * 0.5)) + (sigL * max(0, (kbalance * 0.5)))

  // check for and display output clipping
  sigL, sigR, kclip quickclip balL, balR
  if changed(kclip) == 1 then
  chnset sprintfk("value(%d)", kclip == 1 ? 1 : 0), "clip-c"
  endif

  outs sigL * 0.76, sigR * 0.76
endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
