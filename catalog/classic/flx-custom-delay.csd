<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; flx-custom-delay.csd: A Delay Line Written by Hand
; Steven Yi. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     CustomDelayLine

; ; 0.25 second delay
idel_size =         0.25 * sr
kdelay_line[] init      idel_size
kread_ptr init      1
kwrite_ptr init      0
adel      init      0

asig      =         vco2(0.3, 220 * (1 + int(lfo:k(3, 2, 2))) * expon(1, p3, 4), 10)
asig      =         zdf_ladder(asig, 2000, 4)

kindx     =         0
          while (kindx < ksmps) do
kdelay_line[kwrite_ptr] =         asig[kindx]
adel[kindx] =         kdelay_line[kread_ptr]

kwrite_ptr =         (kwrite_ptr + 1) % idel_size
kread_ptr =         (kread_ptr + 1) % idel_size

kindx     +=        1
          od

          outs      (linen:a(asig, 0, p3, 1))*3.5, (linen:a(adel, 0, p3, 1))*3.5

          endin
</CsInstruments>
<CsScore>
i "CustomDelayLine" 0 10
</CsScore>
</CsoundSynthesizer>
