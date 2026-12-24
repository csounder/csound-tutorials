<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-farey-modern.csd: A Farey Tuning
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // sine wave

// initialise integer n for Farey Sequence F_8
gfarn@global:i = 8

// calculate length of F_8, it should return 23 for |F_8|
gres@global:i = fareyleni(gfarn)

// convert to negative number for the GEN routine because
// the table length won't be a power of 2
// (The length of a Farey Sequence of n > 1 is always an odd number)
glen@global:i = gres * -1

// create F_8 with GENfarey, the negative table number prevents
// unnecessary normalisation (F_8 IS already normalised)
// n      mode:
gfarey@global:i = ftgen(100, 0, glen, "farey", gfarn, 4)
// if mode=4 then 1 is added to each element of F_n.
// Useful for creating just tuning tables that can be read by the cps2pch opcode.

instr 1
  // the very last element of F_n is not needed in the case of tuning tables
  res:i = gres - 1
  // read out and print to file
  ndx:k init 0
  if (ndx < res) then
  elem:k = tab:k(ndx, gfarey)
  ndx = ndx + 1
  endif

endin

instr 2

  ip:i = cps2pch(p4, -100)
  sig:a = poscil:a(0.5, ip, 1)
  env:a = linseg:a(0, 0.1, 1, p3 - 0.2, 1, 0.1, 0)
  outs sig * env, sig * env

endin
</CsInstruments>
<CsScore>
i 1 0 .1

i 2 1 .5 8.00
i 2 + .  >
i 2 + .  >
i 2 + .  >
i 2 + .  >
i 2 + .  >
i 2 + .  >
i 2 + .  >
i 2 + .  >
i 2 + .  >
i 2 + .  >
i 2 + .  >
i 2 + .  >
i 2 + .  >
i 2 + .  >
i 2 + .  >
i 2 + .  >
i 2 + .  >
i 2 + .  >
i 2 + .  >
i 2 + .  >
i 2 + .  >
i 2 + 1  8.22

e
</CsScore>
</CsoundSynthesizer>
