<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// knk-gliding-fm-modern.csd: FM Voice for Tied Notes
// Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

grvL@global:a init 0
grvR@global:a init 0

g_tempo@global:k init 60

opcode rescale(val:i, oldmin:i, oldmax:i, newmin:i, newmax:i):i

  oldrange:i = oldmax - oldmin
  newrange:i = newmax - newmin
  oldsize:i = val - oldmin

  xout (newrange / oldrange) * oldsize + newmin
endop

// return the duration in seconds for the duration measured by clock tempo.
// e.g. If tempo = 120, tempodur(3) => 1.5
opcode tempodur, i, p
  dur:i xin
  result:i = divz:i(60, i(g_tempo), -1)
  xout result * dur
endop

g_altfm@global:i = ftgen(0, 0, 17, 2, 0, 0.2, 0.3, 0.8, 1.0, 0.8, 0.5, 0.2, 0, -0.3, -0.5, -0.8, -1.0, -0.9, -0.7, -0.3, 0) // casio

opcode slidefm, a, iiijo
  amp:i, frq:i, modval:i, slidetime0:i, fn0:i xin
  slidetime:i = slidetime0
  ifn:i = fn0

  mod:i = rescale(modval, 0, 1, 0, 1000)

  if (slidetime <= 0) then
  slidetime = (abs(p3)) * 0.3
  else
  slidetime = tempodur(slidetime)
  endif

  ifn = (ifn == 0 ? g_altfm : ifn)

  tigoto tieinit

  begpitch:i = frq
  prevpitch:i = frq
  begamp:i = amp
  prevamp:i = amp
  begint:i = mod
  prevint:i = mod
  begvib:i = 0
  endvib:i = modval

  goto cont

tieinit:

  begpitch = prevpitch
  prevpitch = frq
  begamp = prevamp
  prevamp = amp
  begint = prevint
  prevint = mod
  begvib = endvib
  endvib = modval

cont:

  vibcontour:k = linseg:k(begvib, abs(p3 * 0.3), begvib, abs(p3 * 0.5), endvib)
  vib:k = vibr(vibcontour, 5, -1)
  vib = portk(vib, 0.08, -1)

  pitchenv:k = linseg:k(begpitch, slidetime, frq)
  ampenv:k = transeg:k(begamp, slidetime, 2, amp)
  intensity:k = transeg:k(begint, slidetime, 0.5, mod)

  a1:a = oscili:a(ampenv + (vib * 0.1), pitchenv + vib, -1, -1)
  aout:a = oscili:a(ampenv, pitchenv + (a1 * intensity), ifn, -1)

  xout aout
endop

instr 1
  cps:i = cpsmidinn(p4)
  amp:i = p5 / 127 * 0.4
  mod:k init 0.3                                          // Modulation, 0 to 1
  send:k init 0.15                                        // Reverb, 0 to 1
  sig:a = slidefm(amp, cps, i(mod), 0.1)
  aL:a = sig
  aR:a = sig
  outs aL * 0.65, aR * 0.65
  grvL = grvL + aL * send
  grvR = grvR + aR * send
endin

instr 99                                                  // a hall for all the notes
  aL:a, aR:a reverbsc grvL, grvR, 0.8, 9000
  outs aL * 0.65, aR * 0.65
  clear grvL, grvR
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0 4    48 90
i 1  0 4    60 75
i 1  0 2    64 85
i 1  0 4    67 80
i 1  2 2    65 100
i 1  4 4    43 90
i 1  4 2    59 75
i 1  4 4    62 85
i 1  4 4    67 80
i 1  6 2    60 100
i 1  8 5    48 90
i 1  8 5    60 75
i 1  8 5    64 85
i 1  8 5    72 80
i 99 0 15.5
e
</CsScore>
</CsoundSynthesizer>
