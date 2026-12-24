<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-shimmer-song-modern.csd: Shimmer: A Piece That Writes Itself
// Steven Yi. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// UTILITY CODE FROM csound-live-code

// Utility opcode for declicking an audio signal. Should only be used in instruments that have positive p3 duration.
opcode declick(ain:a):a
  env:a = linseg:a(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0, 0.01, 0)
  xout ain * env
endop

// Returns random item from karray.
opcode rand, i, k[]
  kvals:k[] xin
  ndx:i = int(random(0, lenarray(kvals)))
  val:i = i(kvals, ndx)
  xout val
endop

// ; Stereo Audio Bus

ga_sbus@global:a[] init 16, 2

// Write two audio signals into stereo bus at given index
opcode sbus_write(bus:i, al:a, ar:a):void
  ga_sbus[bus][0] = al
  ga_sbus[bus][1] = ar
endop

// Mix two audio signals into stereo bus at given index
opcode sbus_mix(bus:i, al:a, ar:a):void
  ga_sbus[bus][0] = ga_sbus[bus][0] + al
  ga_sbus[bus][1] = ga_sbus[bus][1] + ar
endop

// Clear audio signals from bus channel
opcode sbus_clear(bus:i):void
  aclear:a init 0
  ga_sbus[bus][0] = aclear
  ga_sbus[bus][1] = aclear
endop

// Read audio signals from bus channel
opcode sbus_read(bus:i):(a, a)
  aclear:a init 0
  al:a = ga_sbus[bus][0]
  ar:a = ga_sbus[bus][1]
  xout al, ar
endop
instr 1999        // the end
  event_i "e", 0, 36
endin

instr ShimmerReverb
  al:a, ar:a sbus_read 1

  // pre-delay
  al = vdelay3(al, 100, 100)
  ar = vdelay3(ar, 100, 100)

  fbl:a init 0
  fbr:a init 0
  fblvl:i = 0.45

  al = al + (fbl * fblvl)
  ar = ar + (fbr * fblvl)

  // important, or signal bias grows rapidly
  al = dcblock2(al)
  ar = dcblock2(ar)

  al = tanh(al)
  ar = tanh(ar)

  al, ar reverbsc al, ar, 0.95, 16000

  ratio:i = 2
  deltime:i = 100

  fftsize:i = 2048
  overlap:i = fftsize / 4
  winsize:i = fftsize
  winshape:i = 1  // von-Hann window

  fftin:f = pvsanal(al, fftsize, overlap, winsize, winshape)
  fftscale:f = pvscale(fftin, ratio, 0, 1)
  transL:a = pvsynth(fftscale)

  fftin2:f = pvsanal(ar, fftsize, overlap, winsize, winshape)
  fftscale2:f = pvscale(fftin2, ratio, 0, 1)
  transR:a = pvsynth(fftscale2)

  // ; delay the feedback to let it build up over time
  fbl = vdelay3(transL, deltime, deltime)
  fbr = vdelay3(transR, deltime, deltime)

  outs al, ar

  sbus_clear(1)
endin

schedule("ShimmerReverb", 0, -1)

instr Syn
  sig:a = vco2(1, p4)
  sig += vco2(1, p4 * 1.005)
  sig += vco2(1, p4 * 0.997)
  sig = zdf_2pole(sig, expon(1400, p3, 120), 2)
  sig *= p5 * 0.3
  sig = declick(sig * expon(1, p3, 0.001))

  outs sig, sig
  sbus_mix(1, sig * 0.2, sig * 0.2)
endin

instr Run
  num:i = random(4, 7)
  ndx:i = 0
  oct:i = rand(array(-2, -1, 0))
  base:i = int(random(0, 7)) + 60
  inn:i = 0
  while (ndx < num) do
  schedule("Syn", 0, 6, cpsmidinn(base + inn), ampdbfs(-18))
  inn += (ndx % 2) == 0 ? 3 : 4
  ndx += 1
  od

  if (p2 < 120) then
  schedule(p1, rand(array(2, 4, 4, 8, 8, 16)) * 0.5, 0)
  else
  event_i("e", 0, 28)
  endif
endin

schedule("Run", 0, 0)
</CsInstruments>
<CsScore>
i 1999 0 36  // stops after 36 seconds
</CsScore>
</CsoundSynthesizer>
