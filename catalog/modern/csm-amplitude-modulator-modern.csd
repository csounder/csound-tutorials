<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// csm-amplitude-modulator-modern.csd: COSMO: Amplitude Modulator
// Bernt Isak Wærstad. From The Csound Catalog: COSMO: Csound On Stage Musical Operator. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode Ampmod, a, akkkkOOPO
  aIn:a, modOffset0:k, modFreq0:k, modFreqMulti0:k, mix0:k, kmode:k, modIndex0:k, kfeed:k, Wave:k xin
  modOffset:k = modOffset0
  modFreq:k = modFreq0
  modFreqMulti:k = modFreqMulti0
  mix:k = mix0
  modIndex:k = modIndex0
  modOffset = scale(modOffset, 0.5, 0)
  modOffset = limit:k(modOffset, 0, 0.5)
  modIndex = scale(modIndex, 10, 1)
  modFreq = expcurve(modFreq, 30)
  modFreq = scale(modFreq, 30, 0.05)
  modFreqMulti = scale(modFreqMulti, 100, 1)
  modFreq *= modFreqMulti
  mix = scale(mix, 1, 0)
  mix = limit:k(mix, 0, 1)
  modIndex = port(modIndex, 0.01)
  modFreq = port(modFreq, 0.05)
  itab:i = chnget:i("ringmod.table")
  // table init
  if (itab == 0) then
  // generate table according to formula 2 in document
  tablen:i = 2^16
  itab = ftgen(0, 0, tablen, -2, 0)
  i_vb:i = 0.2
  i_vl:i = 0.4
  i_h:i = 0.1
  i_vl_vb_denom:i = ((2 * i_vl) - (2 * i_vb))
  i_vl_add:i = i_h * (((i_vl - i_vb)^2) / i_vl_vb_denom)
  i_h_vl:i = i_h * i_vl
  ndx:i = 0
  chnset itab, "ringmod.table"
  half:i = tablen / 2
  until (ndx >= tablen) do
  iv:i = (ndx - half) / half
  iv = abs(iv)
  if (iv <= i_vb) then
  tablew 0, ndx, itab, 0, 0, 2
  elseif (iv <= i_vl) then
  val:i = i_h * (((iv - i_vb)^2) / i_vl_vb_denom)
  tablew val, ndx, itab, 0, 0, 2
  else
  val = (i_h * iv) - i_h_vl + i_vl_add
  tablew val, ndx, itab, 0, 0, 2
  endif
  ndx += 1
  od
  endif
  // end table init
  if (Wave < 1) then                   // Sine
  Mod:a = lfo:a(0.5, modFreq, 0)
  elseif (Wave >= 1 && Wave < 2) then  // Tri
  Mod = lfo:a(0.5, modFreq, 1)
  elseif (Wave >= 2 && Wave < 3) then  // Pulse
  Mod = lfo:a(0.5, modFreq, 3)
  elseif (Wave >= 3 && Wave < 4) then  // Saw
  Mod = lfo:a(0.5, modFreq, 4)
  elseif (Wave >= 4 && Wave < 5) then  // RevSaw
  Mod = lfo:a(0.5, modFreq, 5)
  endif
  Mod += modOffset
  Mod *= modIndex
  Sine:i = ftgen(0, 0, 65536, 10, 1)   // sine
  aFeed:a init 0
  if kmode == 0 then
  PostGain:k = (modIndex > 1) ? 1 / modIndex : 1
  aAM:a = (aIn + aFeed) * (Mod) * PostGain
  elseif kmode=1 then
  in1:a = ((aIn + aFeed) * 0.5)
  mod2:a = Mod + in1
  in2:a = Mod - in1
  sig1:a = table3:a(mod2, itab, 1, 0.5)
  sig2:a = table3:a(mod2 * -1, itab, 1, 0.5)
  sig3:a = table3:a(in2, itab, 1, 0.5)
  sig4:a = table3:a(in2 * -1, itab, 1, 0.5)
  siginv:a = (sig3 + sig4) * -1
  aAM = sum:a(sig1, sig2, siginv)
  endif
  aFeed = aAM * kfeed
  aOut:a = ntrpol:a(aIn, aAM, mix)
  xout aOut
endop

instr 1
  Offset:k init 1                      // From ring to amplitude modulation, 0 to 1
  Freq:k init 0.4                      // Frequency, 0 to 1
  Multi:k init 0.1                     // Multiply the frequency, 0 to 1
  Mix:k init 0.8                       // Mix, 0 to 1
  kMode:k init 0                       // Model, 0 to 1: amplitude|diode ring
  Index:k init 0.2                     // Index, 0 to 1
  Feed:k init 0.1                      // Feedback, 0 to 0.9
  Wave:k init 0                        // Wave, 0 to 4: sine|triangle|pulse|saw|falling saw
  ain:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  aout:a = Ampmod(ain, Offset, Freq, Multi, Mix, kMode, Index, Feed, Wave)
  outs aout, aout
endin
</CsInstruments>
<CsScore>
i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
