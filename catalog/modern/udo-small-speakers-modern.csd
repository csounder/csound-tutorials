<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// udo-small-speakers-modern.csd: Through a Small Loudspeaker
// Jeanette C. From The Csound Catalog: User-Defined Opcodes. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode m_scene_speakers(inl:a, inr:a, size:i, low:i, high:i, rolloff:i):(a, a)
  // Set up basic variables
  lpfl:a init 0
  hpfl:a init 0
  lpfr:a init 0
  hpfr:a init 0
  // Apply low and high cut
  if rolloff < 1 then
  lpfl = zdf_1pole(inl, high, 0, 0)
  hpfl = zdf_1pole(lpfl, low, 1, 0)
  lpfr = zdf_1pole(inr, high, 0, 0)
  hpfr = zdf_1pole(lpfr, low, 1, 0)
  vol:i = 0.9
  else
  if rolloff <= 2 then
  iq:i = 0.5 + (1.5 * rolloff)
  else
  iq = 2
  endif
  lpfl = zdf_2pole(inl, high, iq, 0)
  hpfl = zdf_2pole(lpfl, low, iq, 1)
  lpfr = zdf_2pole(inr, high, iq, 0)
  hpfr = zdf_2pole(lpfr, low, iq, 1)
  vol = 0.7
  endif
  // apply speaker's resonance
  outl:a = wguide1(hpfl, (340 / size), high / 2, 0.1)
  outr:a = wguide1(hpfr, (340 / size), high / 2, 0.1)
  xout (outl * vol), (outr * vol)
endop

instr 1

  ain:a = diskin2:a("drb-chords.wav", 1, 0, 1)  // the live input
  Size:i = 0.12                                 // Size of the speaker in metres, .04 to .6
  Low:i = 220                                   // Low cut, 40 to 800
  High:i = 4200                                 // High cut, 1000 to 14000
  steep:i = 1
  aL:a, aR:a m_scene_speakers ain, ain, Size, Low, High, steep
  outs aL, aR
endin
</CsInstruments>
<CsScore>
i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
