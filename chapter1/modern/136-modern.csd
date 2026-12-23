<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 136-modern.csd - Vdelay Flanger
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sweep@global:i      = ftgen(19, 0, 1024, -8, .1, 512, .9, 512, .1)

// five variable delay lines, one after the other, mixed together
opcode Flanger(in:a, delay:a, maxDelay:i, stages:i):(a)
  out1:a = vdelay(in, delay, maxDelay)
  rest:a = 0
  if stages > 1 then
    rest = Flanger(out1, delay, maxDelay, stages - 1)
  endif
  xout(out1 + rest)
endop

instr 136
  amp:i      = p4
  noise:i    = p5
  attack:i   = p6
  release:i  = p7
  maxDelay:i = p10                    // in milliseconds

  env:k   = expseg(.001, attack, amp, p3/8, amp * .3, p3 - (attack + release + p3/8), amp * .7, release, .01)
  rate:k  = line(p8, p3, p9)
  delay:a = poscil(maxDelay, rate/p3, Sweep)
  sig:a   = Flanger(rand:a(noise), delay, maxDelay, 5)
  outall(sig * env)
endin

</CsInstruments>
<CsScore>
//ins  strt  dur  amp  noise  atk  rel  rat1  rat2  msdel
i 136  0     6    .5   0.3    .1   1    .3    10    6
i 136  6.5   6    .5   0.3    .1   2    .01   1     5

</CsScore>
</CsoundSynthesizer>
