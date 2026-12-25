<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-resonant-impulses-2-modern.csd: Resonant Impulses 2
// Steven Yi. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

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

// project code

// ; cosine ftable for gbuzz
gcos@global:i = ftgen(0, 0, 16384, 11, 1)

instr 1999                                 // the end
  event_i "e", 0, 30
endin

instr Gesture1
  freq:i = p4
  amp:i = p5
  start_center:i = p6
  end_center:i = p7

  sig:a = gbuzz(amp, freq, 128, 1, 1, gcos)

  center:a = expon:a(start_center, p3, end_center)
  sig = zdf_2pole(sig, center, 23, 2)      // Q=23, mode=2 (Band Pass)
  sig = zdf_2pole(sig, center, 23, 3)      // Q=23, mode=3 (Band Pass, Unity)
  sig = zdf_2pole(sig, center, 23, 3)      // Q=23, mode=3 (Band Pass, Unity)

  sig *= expon(1, p3, 0.001)
  sig = declick(sig)

  al:a, ar:a pan2 sig, random:i(0.1, 0.9)  // random pan

  outs al * 4, ar * 4
  sbus_mix(0, al * 0.3, ar * 0.3)
endin

instr Mix
  al:a, ar:a sbus_read 0

  al, ar reverbsc al, ar, 0.75, 2200

  outs al * 4, ar * 4

  sbus_clear(0)
endin

schedule("Mix", 0, -1)

instr PlayGesture
  irand:i = int(random(0, 4))

  dur:i = random(1, 20)
  freq:i = random(0.2, 16)                 // impulse rate
  amp:i = ampdbfs(random(-12, -6))
  start_center:i = random(100, 8000)
  end_center:i = random(100, 8000)
  schedule("Gesture1", 0, dur, freq, amp, start_center, end_center)
endin

instr Player
  schedule("PlayGesture", 0, 0)

  if (p2 < 120) then
  istart:i = rand(array(1, 1, 1, 2, 2, 6, 12)) * random(0.4, 0.8)
  schedule(p1, istart, 0)
  else
  event_i("e", 0, 28)
  endif
endin

seed (0)
schedule("Player", 0, 0)
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
