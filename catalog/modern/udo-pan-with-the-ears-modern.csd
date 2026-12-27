<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// udo-pan-with-the-ears-modern.csd: Panning by Time and Colour
// Hans Mikelson and Steven Yi. From The Csound Catalog: User-Defined Opcodes. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode pan_delay_and_filtered(sig:a, kpan:k, fco:k, iq:i):(a, a)
  flt:a = moogvcf(sig, fco, iq)

  angle:k = kpan * 3.14159265359 * 0.5         // Compute pan*pi/2
  panl:k = sin(angle)                          // Left pan value
  panr:k = cos(angle)                          // Right pan value
  kpl:k = panl * 0.5 + 0.5                     // Generate a value between .5 and 1
  kpr:k = panr * 0.5 + 0.5                     // Generate a value between .5 and 1
  dell:a = vdelay3(flt, panr * 0.7 + 0.05, 2)  // Delay left side .05 to .7 msec
  delr:a = vdelay3(flt, panl * 0.7 + 0.05, 2)  // Delay right side .05 to .7 msec
  fltl:a = butterlp(dell, 4000 + panl * 10000) // Generate a low pass filtered signal
  fltr:a = butterlp(delr, 4000 + panr * 10000) // Same for the right side
  outl:a = dell * kpan + fltl * (1 - kpan)     // Crossfade between delayed and filtered signal
  outr:a = delr * (1 - kpan) + fltr * kpan     // Same for the right side
  xout outl * kpl, outr * kpr                  // Declick and output
endop

instr 1
  Speed:k init 0.2                             // Turns in a second, 0 to 2
  Place:k init 0.5                             // Place, 0 to 1
  Width:k init 0.5                             // Width of the movement, 0 to 0.5
  Cutoff:k init 9000                           // Brightness, 500 to 12000
  ain:a = diskin2:a("fox.wav", 1, 0, 1)        // the live input
  move:k = poscil:k(Width, Speed)
  kpan:k = limit:k(Place + move, 0, 1)
  aL:a, aR:a pan_delay_and_filtered ain, kpan, Cutoff, 0.1
  outs aL, aR
endin
</CsInstruments>
<CsScore>
i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
