<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-custom-delay-modern.csd: A Delay Line Written by Hand
// Steven Yi. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr CustomDelayLine

  // ; 0.25 second delay
  del_size:i = 0.25 * sr
  kdelay_line:k[] init del_size
  read_ptr:k init 1
  write_ptr:k init 0
  del:a init 0

  sig:a = vco2(0.3, 220 * (1 + int(lfo:k(3, 2, 2))) * expon(1, p3, 4), 10)
  sig = zdf_ladder(sig, 2000, 4)

  indx:k = 0
  while (indx < ksmps) do
  kdelay_line[write_ptr] = sig[indx]
  del[indx] = kdelay_line[read_ptr]

  write_ptr = (write_ptr + 1) % del_size
  read_ptr = (read_ptr + 1) % del_size

  indx += 1
  od

  outs (linen:a(sig, 0, p3, 1)) * 3.5, (linen:a(del, 0, p3, 1)) * 3.5

endin
</CsInstruments>
<CsScore>
i "CustomDelayLine" 0 10
</CsScore>
</CsoundSynthesizer>
